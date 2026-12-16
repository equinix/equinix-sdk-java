.PHONY: all pull fetch patch generate clean codegen validate mod docs move-other patch-post fmt test stage generate-poms

CURRENT_UID := $(shell id -u)
CURRENT_GID := $(shell id -g)

GIT_ORG=equinix
GIT_REPO=equinix-sdk-java
PACKAGE_VERSION=$(shell cat version)
USER_AGENT=${GIT_REPO}/${PACKAGE_VERSION}

OPENAPI_IMAGE_TAG=v7.16.0
OPENAPI_IMAGE=openapitools/openapi-generator-cli:${OPENAPI_IMAGE_TAG}
CRI=docker # nerdctl
OPENAPI_GENERATOR=${CRI} run --rm -u ${CURRENT_UID}:${CURRENT_GID} -v $(CURDIR):/workdir -w /workdir ${OPENAPI_IMAGE}

SPEC_BASE_DIR=spec/services
# Common templates are in templates/. A service in SERVICES_WITH_TEMPLATES can replace a common
# template with a file of the same relative path in templates/services/<service>/. Code generation
# merges both into a temporary directory for each service, and the generator reads that directory.
# Do not add services to this list. New services must use the common templates.
SHARED_TEMPLATE_DIR=templates
SERVICES_WITH_TEMPLATES=fabricv4
TEMPLATE_BUILD_DIR=build/templates
CODE_BASE_DIR=services

# Each service has a settings file at config/services/<service>.mk.
# The per-service targets read it when you set "service". For example: make service=fabricv4 generate
SERVICE_CONFIG_DIR=config/services
SERVICES := $(sort $(patsubst $(SERVICE_CONFIG_DIR)/%.mk,%,$(wildcard $(SERVICE_CONFIG_DIR)/*.mk)))

# These targets need a service. The guard below stops the run before any recipe starts
# when "service" is empty, unset or unknown. Without it, an empty name makes
# "clean" run "rm -rf services/" and delete the generated code of every service.
SERVICE_TARGETS := all fetch patch patch-post generate clean codegen validate
NEEDS_SERVICE := $(filter $(SERVICE_TARGETS),$(MAKECMDGOALS))

# Keep onboard-service as the default target, because the directory rules below come first.
# Plain "make" then prints how to onboard a service.
.DEFAULT_GOAL := onboard-service

ifneq ($(NEEDS_SERVICE),)
  ifeq ($(strip $(service)),)
    $(error service is not set. Usage: make service=<name> <target>. Known services: $(SERVICES))
  endif
  ifneq ($(findstring /,$(service)),)
    $(error Invalid service '$(service)'. The name must not contain '/')
  endif
  ifeq ($(wildcard $(SERVICE_CONFIG_DIR)/$(service).mk),)
    $(error Unknown service '$(service)'. File $(SERVICE_CONFIG_DIR)/$(service).mk does not exist. Known services: $(SERVICES))
  endif

  # Settings from the service file:
  #   SPEC_URL                      required. URL of the OpenAPI spec file.
  #   SPEC_FILE                     local file name of the spec. Default: openapi.yaml.
  #   CODEGEN_EXTRA_ARGS            extra arguments for openapi-generator.
  include $(SERVICE_CONFIG_DIR)/$(service).mk

  ifeq ($(strip $(SPEC_URL)),)
    $(error $(SERVICE_CONFIG_DIR)/$(service).mk does not set SPEC_URL)
  endif

  SPEC_FILE ?= openapi.yaml

  # The fetch recipe reads the URL from the environment, so that the shell never parses it.
  export SPEC_URL

  PACKAGE_NAME=${service}
  CODE_DIR=${CODE_BASE_DIR}/${PACKAGE_NAME}
  SERVICE_TEMPLATE_DIR=${SHARED_TEMPLATE_DIR}/services/${PACKAGE_NAME}
  ifneq ($(wildcard $(SERVICE_TEMPLATE_DIR)),)
    ifeq ($(filter $(service),$(SERVICES_WITH_TEMPLATES)),)
      $(error Service-specific templates are not supported for '$(service)'. Add common templates to $(SHARED_TEMPLATE_DIR) instead)
    endif
  endif
  MERGED_TEMPLATE_DIR=${TEMPLATE_BUILD_DIR}/${PACKAGE_NAME}
  SPEC_FETCHED_DIR=${SPEC_BASE_DIR}/${PACKAGE_NAME}/oas3.fetched
  SPEC_PATCH_DIR=${SPEC_BASE_DIR}/${PACKAGE_NAME}/patches
  SPEC_PATCHED_DIR=${SPEC_BASE_DIR}/${PACKAGE_NAME}/oas3.patched

  # Older services keep spec patches. Code generation then uses the patched spec.
  # A service without spec patches uses the fetched spec directly.
  SPEC_PATCH_FILES := $(shell find ${SPEC_PATCH_DIR} -name '*.patch' 2>/dev/null | sort -n)
  ifneq ($(strip $(SPEC_PATCH_FILES)),)
    SPEC_INPUT_DIR=${SPEC_PATCHED_DIR}
  else
    SPEC_INPUT_DIR=${SPEC_FETCHED_DIR}
  endif

  # Targets that write into a directory list it as an order-only prerequisite (after "|").
  # Make creates the directory when it is missing and ignores its modification time.
  # CODE_DIR is not listed: openapi-generator creates it, and "clean" deletes it.
  fetch: | ${SPEC_FETCHED_DIR}

${SPEC_FETCHED_DIR}:
	mkdir -p $@
endif

# Create the settings file for a new service:
#   make onboard-service service=<name> spec_url=<url>
# Then generate the client with: make service=<name> all
# The recipe reads the values from the environment. The target escapes "$" and "#" when it
# writes the URL, so that Make reads the URL back unchanged. Write a literal "$" as "$$" on the
# command line, as for any Make variable. The URL cannot contain a newline.
# This target does not add the service to the Maven modules in pom.xml or to the dependencies
# in equinix-sdk-java/pom.xml. Edit these files by hand.
onboard-service:
	@set -eu; LC_ALL=C; export LC_ALL; \
	case "$${service:-}" in \
	  '') echo "The service name is missing. Usage: make onboard-service service=<name> spec_url=<url>" >&2; exit 1;; \
	  *[!a-z0-9]*|[0-9]*) \
	    echo "The service name '$$service' is not valid. Use a name that starts with a lowercase letter and has only lowercase letters and digits." >&2; exit 1;; \
	esac; \
	test -n "$${spec_url:-}" || { echo "The spec URL is missing. Usage: make onboard-service service=<name> spec_url=<url>" >&2; exit 1; }; \
	test "$$(printf '%s' "$$spec_url" | wc -l)" -eq 0 || { echo "spec_url must not contain a newline" >&2; exit 1; }; \
	config="$(SERVICE_CONFIG_DIR)/$$service.mk"; \
	test ! -f "$$config" || { echo "$$service is already onboarded" >&2; exit 1; }; \
	mkdir -p "$(SERVICE_CONFIG_DIR)"; \
	escaped=$$(printf '%s' "$$spec_url" | sed -e 's/\$$/$$$$/g' -e 's/#/\\#/g'); \
	printf '%s\n' \
	  "# Settings for the $$service service. The root Makefile reads this file: make service=$$service <target>" \
	  "SPEC_URL:=$$escaped" > "$$config"; \
	echo "Created $$config. Next: make service=$$service all"

all: pull fetch patch generate stage

generate: clean codegen patch-post fmt test generate-poms

pull:
	${CRI} pull ${OPENAPI_IMAGE}

fetch:
	curl --fail --show-error -o ${SPEC_FETCHED_DIR}/${SPEC_FILE} "$$SPEC_URL"

patch:
ifneq ($(strip $(SPEC_PATCH_FILES)),)
	rm -rf ${SPEC_PATCHED_DIR}
	cp -r ${SPEC_FETCHED_DIR} ${SPEC_PATCHED_DIR}

	status=0; \
	for diff in ${SPEC_PATCH_FILES}; do \
		patch --no-backup-if-mismatch -N -t -p1 -i $$diff || status=1; \
	done; \
	exit $$status
else
	@echo "Spec patching is no longer supported. Code generation uses the fetched spec."
	@echo "This target will be removed after all existing spec patches are cleaned up."
endif

patch-post:
	# patch is idempotent, always starting with the generated files
	for diff in $(shell find patches/services/${PACKAGE_NAME} -name \*.patch 2>/dev/null | sort -n); do \
		patch --no-backup-if-mismatch -N -t -p1 -i $$diff; \
	done

clean:
	rm -rf $(CODE_DIR)

# Build the template directory for the service: the common templates first, then the
# service-specific templates on top. A service file replaces the common file with the same path.
codegen:
	rm -rf ${MERGED_TEMPLATE_DIR}
	mkdir -p ${MERGED_TEMPLATE_DIR}
	find ${SHARED_TEMPLATE_DIR} -mindepth 1 -maxdepth 1 ! -name services -exec cp -R {} ${MERGED_TEMPLATE_DIR}/ \;
	if [ -d ${SERVICE_TEMPLATE_DIR} ]; then cp -R ${SERVICE_TEMPLATE_DIR}/. ${MERGED_TEMPLATE_DIR}/; fi
	${OPENAPI_GENERATOR} generate -g java \
		${CODEGEN_EXTRA_ARGS} \
		--http-user-agent "${USER_AGENT}" \
		-p artifactVersion=${PACKAGE_VERSION} \
		-p artifactId="${PACKAGE_NAME}" \
		-p invokerPackage="com.equinix.sdk.${PACKAGE_NAME}" \
		-p apiPackage="com.equinix.sdk.${PACKAGE_NAME}.api" \
		-p modelPackage="com.equinix.sdk.${PACKAGE_NAME}.model" \
		-i ${SPEC_INPUT_DIR}/${SPEC_FILE} \
		-t ${MERGED_TEMPLATE_DIR} \
		-c config/openapi-generator.json \
		-o ${CODE_DIR} \
		--git-repo-id ${GIT_REPO} \
		--git-user-id ${GIT_ORG}

validate:
	${OPENAPI_GENERATOR} validate \
		--recommend \
		-i ${SPEC_INPUT_DIR}/${SPEC_FILE}

# Run a target for every service. patch-all runs all services and then reports a failure.
patch-all:
	status=0; \
	for s in $(SERVICES); do \
		$(MAKE) --no-print-directory service=$$s patch || status=1; \
	done; \
	exit $$status

generate-all: update-manual-versions
	for s in $(SERVICES); do \
		$(MAKE) --no-print-directory service=$$s generate || exit 1; \
	done

# Regenerate the service lists in the umbrella poms (pom.xml and
# equinix-sdk-java/pom.xml) from the directories under services/.
# The generate target runs this task, so "make service=<name> generate"
# adds a new service to both poms. Commit the changes to both poms.
generate-poms:
	script/generate_poms.sh

# This task updates versions in pom files that
# aren't generated by openapi-generator;  the
# assumption here is that generated pom files
# are under sdk/<service>/ and anything closer
# to the root is hand-maintained
update-manual-versions: version
	find . -name pom.xml -maxdepth 2 -type f -exec sed -i.bak '1,/<version>.*<\/version>/s,<version>.*</version>,<version>$(shell cat version)</version>,' {} \;
	find . -name pom.xml.bak -exec rm {} \;

stage:
	test -d .git && git add --intent-to-add .
