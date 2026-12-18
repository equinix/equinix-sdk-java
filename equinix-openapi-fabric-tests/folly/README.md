# Run the Fabric tests against Folly

[Folly](https://github.com/equinix-labs/folly) is a mock of the Equinix APIs. The workflow `.github/workflows/fabricv4_folly_tests.yml` starts Folly with the files in this directory, and runs the tests in `equinix-openapi-fabric-tests` against it. The workflow needs no secrets and does not call the UAT API.

| File | Content |
|---|---|
| `folly.yaml` | Root configuration: token operation, seeds, list rules, and state machines for resources that have seeds. |
| `scenarios/` | Scenario files. Each one describes the lifecycle of resources that the tests create (routing protocols, IP blocks, Internet Access services). |
| `users.json` | Test data. It has the same format as the `TEST_DATA_UAT_USERS` secret. It has no real credentials. |

## Run the tests on your machine

1. Build Folly. In a clone of Folly, run `npm ci`, `npm run build`, and `node dist/cli.js sync --out <this directory>/specs --only fabricv4,accesstokenv1`.
2. Start Folly: `node dist/cli.js serve --config <this directory>/folly.yaml --port 4010`.
3. Install the SDK: `mvn install -DskipTests -f services/fabricv4/pom.xml`.
4. In `equinix-openapi-fabric-tests`, run:

   ```shell
   TEST_DATA_UAT_USERS="$(jq -c . folly/users.json)" mvn test -Dtest=CloudRoutersApiTest -DenvUrl=http://127.0.0.1:4010
   ```

The `specs` directory is not in git.

## How Folly answers

- **Token.** `POST /oauth2/v1/token` returns a new token. Every other request needs a token that Folly issued.
- **Seeds and list rules.** The ports and one connection exist when Folly starts. The search and list operations return every stored resource: the seeds and the resources that the tests created. A search test therefore finds the resource that it created.
- **Lifecycles.** Folly keeps the resources that the tests create. The states change as in the live API (for example a routing protocol is `PROVISIONING`, then `PROVISIONED` after one read).
- **Fixed responses (temporary).** Five reads have a fixed answer: the metro by code, the router package by code, and the three list operations of service profiles. Folly cannot seed these yet (see below). `fixed` is deprecated in Folly, and Folly logs a warning at start.

## Tests that the workflow does not run

| Test | Reason |
|---|---|
| `InternetAccessApiTest` (all) | The OpenAPI spec documents the status 202 for `createEiaService`. The test expects 201. The other tests need the service that the first test creates. |
| `ConnectionsApiTest#updateConnectionByUuid` | The test expects 202 for the PATCH. Folly answers 200. |
| `ServiceProfilesApiTest#getServiceProfile` | Folly does not accept seeds for service profiles: the read response of the spec has the media type `application/json; charset=UTF-8`, and the check of the seed does not accept it. The tests read a profile from a list that is fixed. |

The exclusions are in the `matrix` of the workflow. To run one of these tests again, remove it from the `exclude` value after Folly supports it.

## Known differences from the live API

- Tests that wait for a connection to reach `DELETED` read `operation.equinixStatus`. Folly changes only the top-level `state`, so these waits run to their time limit and print a message. They do not fail the test.
- The service profile lists are fixed, so a service profile that a test creates is not in them.
