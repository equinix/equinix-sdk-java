# Run the Fabric tests against Folly

[Folly](https://github.com/equinix-labs/folly) is a mock of the Equinix APIs. The workflow `.github/workflows/fabricv4_folly_tests.yml` starts Folly with the files in this directory, and runs the tests in `equinix-openapi-fabric-tests` against it. The workflow needs no secrets and does not call the UAT API.

| File | Content |
|---|---|
| `folly.yaml` | Folly configuration: token operation, fixed responses, and resource lifecycles. |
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
- **Resources.** For create, read, update, and delete, Folly keeps the resources that the tests create. The `resources` entries in `folly.yaml` set the states that these resources go through (for example a routing protocol: `PROVISIONING`, then `PROVISIONED` after one read).
- **Fixed responses.** Folly does not build search and list responses from the stored resources. The `fixed` entries return one answer for every request. The metro, the ports, the service profiles, and the connections in these answers are test data.

## Tests that the workflow does not run

| Test | Reason |
|---|---|
| `InternetAccessApiTest` (all) | The OpenAPI spec documents the status 202 for `createEiaService`. The test expects 201. The other tests need the service that the first test creates. |
| `ConnectionsApiTest#getConnectionByUuid` | The test reads a connection from a search response. Folly has only the connections that a client created, so it answers 404. |
| `ConnectionsApiTest#updateConnectionByUuid` | The test expects 202 for the PATCH. Folly answers 200. |
| `ServiceProfilesApiTest#getServiceProfile` | The same cause as `getConnectionByUuid`. |

The exclusions are in the `matrix` of the workflow. To run one of these tests again, remove it from the `exclude` value after Folly supports it.

## Known differences from the live API

- Tests that wait for a connection to reach `DELETED` read `operation.equinixStatus`. Folly changes only the top-level `state`, so these waits run to their time limit and print a message. They do not fail the test.
- A test that depends on search results sees the fixed answer. A search test passes only when the fixed answer holds what the test checks.
