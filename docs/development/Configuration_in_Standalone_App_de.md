# CAS-Standalone konfigurieren

Die rechtlichen URLs für das Impressum, die Nutzungsbedingungen und die Datenschutzrichtlinie sowie der Text, der
bei einem Klick auf den Passwort-Vergessen-Button angezeigt wird, werden in der Konfiguration des CES definiert. Beim Start des
Dogus werden die Werte aus der Konfiguration ausgelesen und entsprechend gesetzt.

Wenn das CAS als Standalone-App außerhalb des CES gebaut und gestartet wird, können die URLs und der Hinweistext für ein
vergessenes Passwort in `app/src/main/resources/custom_messages.properties` angegeben werden. Die Datei unterstützt
folgende Schlüssel:

- `legal.url.terms.of.service` - Definiert die URL für die Nutzungsbedingungen 
- `legal.url.imprint` - Definiert die URL für das Impressum
- `legal.url.privacy.policy` - Definiert die URL für die Datenschutzrichtlinie 
- `forgot.password.text` - Definiert den Text, der bei einem Klick auf den Passwort-Vergessen-Button angezeigt wird

Eine Beispiel-`custom_messages.properties` sieht folgendermaßen aus:
```
legal.url.terms.of.service=https://platform.cloudogu.com/de/legal/terms/
legal.url.imprint=https://platform.cloudogu.com/de/legal/imprint/
legal.url.privacy.policy=https://platform.cloudogu.com/de/legal/privacy/
forgot.password.text=Contact your admin
```
## Troubleshooting

### Java Compiler Level stimmt nicht mit der Version des installierten Java Projekts überein
CAS ist ein Gradle-Projekt. Gradle verwendet NICHT das aktuell konfigurierte IntelliJ SDK und muss separat konfiguriert werden.
Wenn IntelliJ einen Versionskonflikt meldet, wähle unter
**Einstellungen > Build, Execution, Deployment > Build Tools > Gradle** für die Gradle-JVM ein Java-25-SDK aus.
![sdk für gradle konfigurieren](figures/gradle_java_sdk.png)
