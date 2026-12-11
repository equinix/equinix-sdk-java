# Settings for the fabricv4 service. The root Makefile reads this file: make service=fabricv4 <target>
SPEC_URL:=https://docs.equinix.com/api-catalog/fabricv4/openapi.yaml
# fabricv4 is the only service with service-specific templates. All other services use the shared templates in templates/.
TEMPLATE_DIR:=templates/services/fabricv4
