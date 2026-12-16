# Setup for the Integration Tests

The Cypress tests run against an already-running CAS in a Multinode EcoSystem.

## Prerequisites

Install the Node.js and Yarn versions specified in [`mise.toml`](../../mise.toml). Then install the dependencies:

```shell
cd integrationTests
yarn install --frozen-lockfile
```

## Configuration

Set `baseUrl` in [`cypress.config.js`](../../integrationTests/cypress.config.js) to the HTTPS address of the test system. Under `env`, set `AdminUsername`, `AdminPassword`, and `AdminGroup` for that system. Cypress selects the Multinode scenarios based on the admin username `team-ces`.

The OAuth tests use the test client's `ClientID` and `ClientSecret`. The expected values for the password hint and legal links are set in `PasswordHintText`, `PrivacyPolicyURL`, `TermsOfServiceURL`, and `ImprintURL`.

## Preparing the Integration Tests

1. **OAuth:** Place [`inttest-1000.json`](../../integrationTests/services/inttest-1000.json) in the CAS pod's `/etc/cas/services/production/` directory. This file registers the `inttest` service. The client ID and secret must match the Cypress configuration.
2. **Passwords and legal links:** In the `cas-config` ConfigMap, set `forgot_password_text` and `legal_urls` under `data.config.yaml` to match the Cypress configuration. In the `global-config` ConfigMap, enable the `password-policy` rules for uppercase and lowercase letters, digits, and special characters, and set `min_length` to `14`.
3. **OIDC:** Use the repository's [Keycloak manifests](../../integrationTests/k8s) and [setup scripts](../../integrationTests/keycloak/k8s). The **Setup Configs and Keycloak** stage in the [Jenkinsfile](../../Jenkinsfile) shows how to configure the `Test` realm, the `cas` client, and the `tester` user in the `testers` group. Add the `oidc` settings to `cas-config` and store the client secret in the sensitive CAS configuration.

Before running the tests, make sure CAS has started with the updated configuration.

## Running the Integration Tests

Run either command from `integrationTests`:

- `yarn cypress run` runs the tests in the terminal.
- `yarn cypress open` opens Cypress for an interactive test run.

The [Multinode test run in Jenkins](Upgrading_CAS_en.md#5-integration-tests--multinode-jenkins-parameter) sets up the test system.
