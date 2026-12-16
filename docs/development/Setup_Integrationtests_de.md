# Setup für die Integrationstests

Die Cypress-Tests laufen gegen ein bereits gestartetes CAS in einem Multinode-EcoSystem.

## Voraussetzungen

Installiere Node.js und Yarn in den Versionen aus [`mise.toml`](../../mise.toml). Installiere anschließend die Abhängigkeiten:

```shell
cd integrationTests
yarn install --frozen-lockfile
```

## Konfiguration

Passe in [`cypress.config.js`](../../integrationTests/cypress.config.js) die `baseUrl` an die HTTPS-Adresse des Testsystems an. Hinterlege unter `env` die passenden Werte für `AdminUsername`, `AdminPassword` und `AdminGroup`. Cypress wählt die Multinode-Szenarien anhand des Admin-Benutzernamens `team-ces` aus.

Die OAuth-Tests verwenden `ClientID` und `ClientSecret` des Testclients. Die erwarteten Werte für den Passwort-Hinweis und die rechtlichen Links stehen unter `PasswordHintText`, `PrivacyPolicyURL`, `TermsOfServiceURL` und `ImprintURL`.

## Vorbereiten der Integrationstests

1. **OAuth:** Hinterlege [`inttest-1000.json`](../../integrationTests/services/inttest-1000.json) im Verzeichnis `/etc/cas/services/production/` des CAS-Pods. Die Datei enthält die Service-Registrierung für `inttest`. Client-ID und Secret müssen zur Cypress-Konfiguration passen.
2. **Passwort und rechtliche Links:** Setze in der ConfigMap `cas-config` unter `data.config.yaml` die Schlüssel `forgot_password_text` und `legal_urls` entsprechend der Cypress-Konfiguration. Aktiviere in der ConfigMap `global-config` unter `password-policy` die Regeln für Groß- und Kleinbuchstaben, Ziffern und Sonderzeichen und setze `min_length` auf `14`.
3. **OIDC:** Verwende die [Keycloak-Manifeste](../../integrationTests/k8s) und die [Setup-Skripte](../../integrationTests/keycloak/k8s) aus dem Repository. Die Stage **Setup Configs and Keycloak** im [Jenkinsfile](../../Jenkinsfile) zeigt die Einrichtung für den Realm `Test`, den Client `cas` und den Testnutzer `tester` in der Gruppe `testers`. Übernimm die `oidc`-Einstellungen in `cas-config` und hinterlege das Client-Secret in der sensiblen CAS-Konfiguration.

Stelle vor dem Testlauf sicher, dass CAS mit der aktualisierten Konfiguration gestartet wurde.

## Starten der Integrationstests

Führe in `integrationTests` einen der folgenden Befehle aus:

- `yarn cypress run` führt die Tests in der Konsole aus.
- `yarn cypress open` öffnet Cypress für einen interaktiven Testlauf.

Der [Multinode-Testlauf in Jenkins](Upgrading_CAS_de.md#5-integrationstests--multinode-jenkins-parameter) übernimmt die Einrichtung des Testsystems.
