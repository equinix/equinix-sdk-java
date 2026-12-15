# Fabric java SDK

[![Experimental](https://img.shields.io/badge/Stability-Experimental-red.svg)](https://github.com/equinix-labs/equinix-labs/blob/main/uniform-standards.md)

> **[Experimental](https://github.com/equinix-labs/equinix-labs/blob/main/experimental-statement.md)**
> Experimental Fabric SDK for Java. Don't use it in production. Examples demonstrate that this client is usable. Please submit patches and open issues with your experience. This repo contains java code generated from customized Equinix Fabric OAS3. The client is generated using the java client support built into the openapi-generator.

## Prerequisite:

1. Jq (https://stedolan.github.io/jq/) : Jq command is used inside makefile to format OAS 3.0 JSON read from Equinix Public Url.
   ```
    brew install jq
   ```

2. Docker : We generate the fabric-java client by utilising the openapi-generator-cli docker image to consume the Fabric OAS 3.0 spec which is provided as option in makefile. To install docker refer to: https://docs.docker.com/engine/install/.

3. Building the API client library requires:
   1. Java 1.7+
   2. Maven

## Generate and build equinix fabric java client:

Using openapi-generator-cli v3 docker image :
```
make service=fabricv4 generate
```

Set `service=<service>` to run a task for one service. The task stops with an error when `service` is empty or unknown.
To generate all services, run `make generate-all`.

This will:
1. Clean the generated code of the service
2. Apply the output patches in `patches/services/<service>` after code generation
3. Generate the Fabric Java SDK Client with the openapi generator cli docker image (Version of image specified in the Makefile)

To download the spec and apply the spec patches, run `make service=fabricv4 fetch patch` before `generate`.
To do all of these steps, run `make service=fabricv4 all`.

## Repository contents

- `Makefile` includes tasks to generate and validate the full SDK, to onboard a new service to the SDK, and to generate and validate a single service. Set `service=<service>` to run a task for a single service.
- `config/services/<service>.mk` includes the settings of a single service: the spec URL and optional settings such as generator arguments
- `spec/services/<service>/oas3.fetched` a directory of the latest fetched OpenAPI spec for a single service
- `spec/services/<service>/oas3.patched` a directory of the latest patched OpenAPI spec for a single service (only for services onboarded before spec patching was removed)
- `spec/services/<service>/patches/*.patch` patch files to apply against the fetched OpenAPI spec for a single service (only for services onboarded before spec patching was removed)
- `patches/services/<service>/*.patch` patch files to apply against the generated code of a single service
- `templates` common openapi-generator templates. Every service uses them.
- `templates/services/<service>` service-specific openapi-generator templates. A file here replaces the common template with the same relative path for that service only. Other common templates still apply. Only fabricv4 has service-specific templates today. Prefer a common template when the change applies to every service.
- `build/templates/<service>` the merged templates (common plus service-specific) that `make codegen` builds for each service. It is not committed.
- `services/<service>` generated Java client for a single service

## Automatic sync with the API catalog

The SDK follows the [Equinix API catalog](https://docs.equinix.com/.well-known/api-catalog) (RFC 9727).  The `Sync SDK with API catalog` workflow runs on weekdays.  You can also run it from the Actions page.  For every catalog entry whose anchor is `https://docs.equinix.com/api-catalog/<name>/`, the workflow starts one parallel job:

- If `config/services/<name>.mk` does not exist, the job onboards the API.  It runs `make onboard-service` with the spec URL from the catalog, and then runs `make service=<name> fetch patch generate`.  Then it opens a PR.
- If `config/services/<name>.mk` exists, the job syncs the API.  It runs `make service=<name> fetch patch generate`, and then opens a PR if anything changed.

Each make target runs in its own workflow step.  The job then builds the generated client with Maven.  A PR is a draft if the spec patch (for older APIs), the code generation or the Maven build fails, and the PR comment names the step that failed.  If the scaffolding or the spec fetch fails, the job fails and no PR opens.  If an API already has an open PR from a previous run, the job refreshes that PR with the current catalog spec.  The job changes the PR branch only when the generated result differs.  The job skips the API when a person added commits to the PR branch, so that it does not overwrite manual fixes.  The draft status of an existing PR does not change.  A person must change it.  It never removes an API that is in the SDK but not in the catalog.  It only reports that API in the run log.

The `generate` target adds a new service to the Maven modules in `pom.xml` and to the dependencies in `equinix-sdk-java/pom.xml`.  The job commits both files with the generated code.

Run `script/plan_catalog_sync.sh` locally to preview the work.

## Onboard a new service manually

To add support for a new Equinix service to this SDK, you first need to publish a valid, complete OpenAPI spec for that service.  Once the OpenAPI spec is published:

1. Choose a name for the service
    - The name should start with a lower-case letter and have only lower-case letters and digits; we recommend basing the name on the API URL.  For example, given a service `api.equinix.com/mysvc/v9`, a good service name would be `mysvcv9`
2. Find the URL to the OpenAPI spec for the service
    - The OpenAPI spec must be served on a URL that is publicly available and does not require authentication
3. Run `make onboard-service service=<service> spec_url=<url>`, where `<service>` is the name from (1) and `<url>` is the URL from (2)
4. Run `make service=<service> all` to download the spec and generate the initial client
5. Check that step 4 added the service to the `modules` in `pom.xml` and to the dependencies in `equinix-sdk-java/pom.xml`, and commit both files

Step 3 creates a new file `config/services/<service>.mk`.

If initial generation fails, you may need to change the shared templates (in `templates/`) or add output patches (`patches/services/<service>/*.patch`) for your service.  Create the patch directory when you need it.  A change to a shared template changes the generated code of every service, so regenerate all services (`make generate-all`) in the same PR.  Do not patch the spec for a new service.  Ask the API owner to fix the published spec.

## Umbrella poms:

The root `pom.xml` lists every service module. `equinix-sdk-java/pom.xml` lists every service dependency.
The text between the `BEGIN GENERATED` and `END GENERATED` comments in these files comes from the
directories under `services/`. The script `script/generate_poms.sh` writes it.

* The `generate` make target runs the script. `make service=<service> generate` adds the service to both poms.
* `make generate-poms` runs the script without generating code.
* Do not edit the generated blocks by hand.
* Commit the changes to both poms with the generated code.

## Running sample:

Build generated client (The Makefile command `make generate` includes these commands as well):
```
cd equinix-openapi-fabric
mvn clean package
```

Create a sample file with the following code:
```java
// Import classes:
import com.equinix.sdk.fabricv4.ApiClient;
import com.equinix.sdk.fabricv4.ApiException;
import com.equinix.sdk.fabricv4.Configuration;
import com.equinix.openapi.fabric.auth.*;
import com.equinix.sdk.fabricv4.model.*;
import com.equinix.sdk.fabricv4.api.PortsApi;
import java.util.UUID;

public class Example {
  public static void main(String[] args) {
    ApiClient defaultClient = Configuration.getDefaultApiClient();
    defaultClient.setBasePath("https://api.equinix.com");
    
    // Configure HTTP bearer authorization: BearerAuth
    HttpBearerAuth BearerAuth = (HttpBearerAuth) defaultClient.getAuthentication("BearerAuth");
    BearerAuth.setBearerToken("<GetBearerTokenFromDeveloperPortal>");

    PortsApi apiInstance = new PortsApi(defaultClient);
    try {
      Port result = apiInstance.getPortByUuid(UUID.fromString("<RetrievePortUUIDFromFabricPortal>"));
      System.out.println(result);
    } catch (ApiException e) {
      System.err.println("Exception when calling ConnectionsApi#createConnection");
      System.err.println("Status code: " + e.getCode());
      System.err.println("Reason: " + e.getResponseBody());
      System.err.println("Response headers: " + e.getResponseHeaders());
      e.printStackTrace();
    }
  }
}
```

Sample can be run by consuming local jars produced after building generated fabric-java client 
(Notice that the version numbers in the jar path will change over time, input correct path into
the `<current_version_#>` space in the command and the name of your example file into 
`<your-example-name>` below):
```
java -classpath "equinix-openapi-fabric/target/equinix-openapi-fabric-<current_version_#>.jar:equinix-openapi-fabric/target/lib/*" <your-example-name>.java
```

## Contribution guidelines

### Code Changes

No manual code changes should be made. All .java files are generated with the OpenAPI Generator CLI.
If there are updates you think should be made to the generated client then they should be handled
through patches. The patching process is detailed below.

### Patching OAS 3.0 Spec

This section applies only to services that were onboarded before spec patching was removed (those with spec patches in `spec/services/<service>/patches/`, today `fabricv4`).  New services generate code directly from the fetched spec.  Their `patch` target only prints a message, and it will be removed after all existing spec patches are cleaned up.  Do not add spec patches for them.  If generated code needs a fix that a spec change cannot give, use an output patch in `patches/services/<service>/`.

1. Make changes in ``spec/services/<service>/oas3.patched/`` dir.
2. Create a patch file in equinix-sdk-java:
   ```
   cd spec/services/<service>
   git diff oas3.patched/ > patches/<patchfilename>
   cd ../../..
   ```
3. ``patchfilename`` should be in format: ``<patch_index>-<short_patch_decription_or_identifier>.patch``
4. Run ``make service=<service> patch`` to reapply the changes to the fetched OpenAPI spec and confirm that the patched spec includes the expected changes
5. Run ``make service=<service> generate`` to regenerate the code using the patched spec and confirm that the code generates successfully and works as expected
6. Before pushing changes, commit ``spec/services/<service>/oas3.patched`` along with the patch file.

### Updating the OpenAPI spec for a service

1. Publish the updated OpenAPI specification (that happens outside of this repository)
2. If necessary, update `SPEC_URL` in `config/services/<service>.mk` to match the URL where the updated OpenAPI specification is published
3. Go to the [Actions page](https://github.com/equinix/equinix-sdk-java/actions) and click the `Sync SDK with API catalog` workflow.  This workflow also runs on weekdays, so you can wait for the next run instead.
4. Click the gray `Run workflow` button, check that `main` is selected in the popup, and then click the green `Run workflow` button in the popup to run the sync workflow
5. The sync workflow will open a Pull Request (PR) that includes the OpenAPI specification updates as well as any code changes caused by the update.

The sync workflow covers only the APIs that are in the API catalog.  For a service that is not in the catalog, run `make service=<service> fetch patch generate` locally and open a PR with the changes.
