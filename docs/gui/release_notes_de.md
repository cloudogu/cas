# Release Notes

Im Folgenden finden Sie die Release Notes für das CAS-Dogu. 

Technische Details zu einem Release finden Sie im zugehörigen [Changelog](https://docs.cloudogu.com/de/ecosystem/operations-manual/dogus/cas/changelog).

## [Unreleased]

## [v8.0.7-1] - 2026-12-31
### Security
- Apereo CAS auf 8.0.7 aktualisiert (Sicherheitshinweise vom [17.12.2026](https://apereo.github.io/2026/12/17/vuln/) und [30.12.2026](https://apereo.github.io/2026/12/30/vuln/))

## [v8.0.5-4] - 2026-12-30
### Fixed
- Viele gleichzeitige Anmeldungen führen nicht mehr dazu, dass alle weiteren Anmeldungen bis zu einem Neustart von CAS hängen bleiben

## [v8.0.5-3] - 2026-12-16
### Changed
- Die Dokumentation veralteter Versionen wurde entfernt. Referenzen auf Classic-CES wurden durch MN-CES ersetzt.

## [v8.0.5-2] - 2026-12-15
### Fixed
- Die Anmeldung schlägt nicht mehr mit dem Fehler „400 – Request header is too large“ fehl, wenn der Browser viele Cookies anderer Dogus mitschickt

## [v8.0.5-1] - 2026-12-08
### Security
- Apereo CAS auf 8.0.5 aktualisiert

## [v8.0.3-5] - 2026-11-27
### Fixed
- Unterschiedliche E-Mails beim Ablauf von persönlichen Zugriffschlüsseln und technischen Konten
- Das Aktivieren der Zwei-Faktorauthentifizierung erfolgt nun über die globale Konfiguration

## [v8.0.3-4] - 2026-11-25
### Fixed
- XSS-schwachstelle bei der Zweifaktor-Authentifizierung behoben

## [v8.0.3-3] - 2026-11-25
### Security
- Sicherheitslücke [CVE-2026-59414](https://nvd.nist.gov/vuln/detail/CVE-2026-59414) geschlossen
- Sicherheitslücke [CVE-2026-59378](https://nvd.nist.gov/vuln/detail/CVE-2026-59378) geschlossen
- Sicherheitslücke [CVE-2026-59273](https://nvd.nist.gov/vuln/detail/CVE-2026-59273) geschlossen

## [v8.0.3-2] - 2026-11-24
### Added
- Vor Ablauf eines Zugriffschlüssels oder technischen Kontos werden nun 30/14/7 und 1 Tag vorher Benachrichtigungen an den Eigentümer des Schlüssels versendt.

## [v8.0.3-1] - 2026-11-19
### Changed
- CAS auf v8.0.3 aktualisiert

### Security
- Verwenden der Alpine-Repositorys des Basis-Images anstelle der angehefteten

## [v8.0.2-11] - 2026-11-12
### Fixed
- Englische Übersetzungsprobleme im Zwei-Faktor-Authentifizierungs Workflow korrigiert

### Added
- Dokumentation für Zwei-Faktor-Authentifizierung hinzugefügt

## [v8.0.2-10] - 2026-11-02
### Changed
- Die Zwei-Faktor-Authentifizierung (2FA) mit einer Authenticator-App steht jetzt als vollständig unterstützte Funktion zur Verfügung.

## [v8.0.2-9] - 2026-10-28
### Security
- [#390] Die Schlüssel, mit denen die Zwei-Faktor-Anmeldung abgesichert wird, werden nun verschlüsselt in der Dogu-Konfiguration abgelegt.

## [v8.0.2-8] - 2026-10-23
- Es wurden nur technische Änderungen durchgeführt in Vorbereitung für die Integration des CAS in die LOP-IdP-Komponente.

## [v8.0.2-7] - 2026-10-13
### Changed
Benutzer aus föderierten Logins werden nun regelmäßig mit dem jeweiligen Login-Anbieter abgeglichen. So wird verhindert, 
dass sie nach ihrer Löschung weiterhin PATs verwenden.
- API zum Validieren von persönlichen Zugriffsschlüsseln ohne eigentlich CAS Login

## [v8.0.2-6] - 2026-10-09
### Added
- API zum Validieren von persönlichen Zugriffsschlüsseln ohne eigentlichen CAS Login

## [v8.0.2-5] - 2026-10-05
### Changed
- CAS auf v8.0.2 aktualisiert

## [v8.0.2-4] - 2026-09-28
### Fixed
- Benutzer können generierte PATs nicht mehr zur Anmeldung in der UI benutzen.

## [v8.0.2-3] - 2026-09-24
- Wir haben nur technische Änderungen vorgenommen. Näheres finden Sie in den Changelogs.

## [v8.0.2-2] - 2026-09-21
### Fixed
- Es wurde ein Problem behoben, bei dem OIDC-Clients mit strenger Token-Prüfung die Anmeldung mit „Self signed JWK header is not valid" abgelehnt haben.

## [v8.0.2-1] - 2026-09-10
### Added
- PAT API und Authentifizierung

## [v8.0.1-1] - 2026-09-08
### Changed
- CAS auf v8.0.1 aktualisiert

## [v7.3.7-5] - 2026-09-03
### Security
- Upgrade von Tomcat 11.0.22 auf 11.0.25, um 19 CVEs zu schließen

### Added
- Die technischen Vorraussetzungen für die Anlage von Personal Access Tokens wurden geschaffen.

## [v7.3.7-4] - 2026-07-24
### Fixed
- Es wurde eine Fehlermeldung hinzugefügt, wenn das Dogu wegen doppelten Schlüsseln im Konfigurationsbereich `config/_global/certificate/additional/toc` gestartet wird.

## [v7.3.7-3] - 2026-07-10
### Fixed
- Es wurde ein Problem behoben, bei dem Passwort-Zurücksetzen-E-Mails für interne E-Mail-Adressen ohne öffentliche Top-Level-Domain (z. B. `admin@ces.local`) nicht zugestellt wurden.

### Security
- Sicherheitslücken geschlossen [CVE-2026-22732](https://nvd.nist.gov/vuln/detail/CVE-2026-22732), [CVE-2026-40477](https://nvd.nist.gov/vuln/detail/CVE-2026-40477), [CVE-2026-40478](https://nvd.nist.gov/vuln/detail/CVE-2026-40478), [CVE-2026-41901](https://nvd.nist.gov/vuln/detail/CVE-2026-41901) und [CVE-2025-14813](https://nvd.nist.gov/vuln/detail/CVE-2025-14813).

## [v7.3.7-2] - 2026-07-02
- Dieses Release behebt ein Problem mit dem Löschdialog eines Multifaktor-Geräts.

## [v7.3.7-1] - 2026-06-25
- Upgrade CAS zu Version 7.3.7
- Bei der Aufforderung zum Ändern des Passworts muss zur Sicherheit nun erneut das aktuelle Passwort eingegeben werden.
- Mehrfaktor-Authetifizierung benötigt nun die Eingabe eines Tokens oder Scratch-Codes zur Löschung eines Zweifaktor-Geräts.
  - Hinweis: Eine Falscheingabe von diesem Token führt zu einem Errorlog in Cas

## [v7.2.7-20] - 2026-06-24
- Es wurden nur technische Änderungen durchgeführt in Vorbereitung für die Integration des CAS in die LOP-IdP-Komponente.

## [v7.2.7-19] - 2026-06-03
- Es wurde ein Problem behoben, bei dem die Integrationstests in einer Multinode Umgebung fehlschlugen.

## [v7.2.7-18] - 2026-06-02
### Security
- Sicherheitslücke [CVE-2026-31789](https://nvd.nist.gov/vuln/detail/CVE-2026-31789) geschlossen

## [v7.2.7-17] - 2026-05-28
- Redundante Funktion zum stoppen des Blueprint Operators in der Jenkins Datei gelöscht.

## [v7.2.7-16] - 2026-05-12
- Es wurde ein Problem behoben, bei dem der Java-Heap-Speicher zu niedrig war, obwohl die Speicheranforderung des Pods ausreichend konfiguriert war.
  Dies führte gelegentlich zu einem Java-Heap-Speicherfehler.

## [v7.2.7-15] - 2026-04-17
- Es wurden nur technische Änderungen durchgeführt in Vorbereitung für die Integration des CAS in die LOP-IdP-Komponente.

## [v7.2.7-14] - 2026-04-10
- Es wurden nur technische Änderungen durchgeführt in Vorbereitung für die Integration des CAS in die LOP-IdP-Komponente.

## [v7.2.7-13] - 2026-04-07
- Diesese Release ermöglicht beim Einsatz als Mulitnode-Komponente die Nutzung der neuen Service-Registration-API.
- Für den Einsatz als Dogu ändert sich nichts.

## [v7.2.7-12] - 2026-03-26
### Changed
- Es wurden nur technische Änderungen durchgeführt in Vorbereitung für die Integration des CAS in die LOP-IdP-Komponente.

## [v7.2.7-11] - 2026-03-26
### Behoben
- Es wurde ein Problem mit großgeschriebenen FQDNs behoben, welches die Authentifizierung in bestimmten Dogus verhindert hat.

## [v7.2.7-10] - 2026-03-10
### Behoben
- Es wurde ein Problem behoben,  bei dem Back-Channel Logouts aus lokalen Clustern nicht möglich waren.
  - Lokale URLs, wie z.B. *.localhost und *.localdomain können mit dem Schlüssel `allow_local_urls` erlaubt werden.

## [v7.2.7-9] - 2026-03-06
### Added
- Experimentelle Zwei-Faktor-Authentifizierung mit TOTP
  - weitere Details siehe die [Dokumentation](../operations/two_factor_authentication_de.md)

## [v7.2.7-8] - 2026-02-19
### Fixed
- Dieses Release behebt ein Problem mit dem Local-Config-Volume in einem K8s-Cluster.

## [v7.2.7-7] - 2026-02-12
### Security
- Sicherheitslücke geschlossen [CVE-2025-61732](https://avd.aquasec.com/nvd/2026/CVE-2025-61732) und [CVE-2025-68121](https://avd.aquasec.com/nvd/2026/CVE-2025-68121).

## [v7.2.7-6] - 2026-01-29
### Security
- Sicherheitslücke geschlossen [cve-2025-15467](https://avd.aquasec.com/nvd/2025/cve-2025-15467/)

## [v7.2.7-5] - 2025-11-26
- Die Standardeinstellungen für Java-Heap-Größe, Speicheranforderung und -limit wurden aktualisiert. 

## [v7.2.7-4] - 2025-10-27
- Dieses Release behebt einen Upgrade-Fehler in solchen Umgebungen, die einen externen Verzeichnisdienst und nicht ein LDAP-Dogu verwenden. 

## [v7.2.7-3] - 2025-10-23
### Behoben
- Es wurde ein Problem behoben, bei dem gemischte Spring-Boot Versionen im Konflikt standen.

## [v7.2.7-2] - 2025-10-17
### Sicherheit
- Behebung von CVE-2025-41232, das eine Sicherheitslücke in Spring Security schließt, die unautorisierte Zugriffe ermöglichen konnte.

## [v7.2.7-1] - 2025-10-06
### Anpassungen
- Upgrade CAS zu Version 7.2.7

## [v7.2.6-3] - 2025-09-18
### Anpassungen
-"ldap" wurde zu einer nicht-optionalen Abhängigkeit gemacht, um zu vermeiden, dass kein LDAP‑Service‑Account vorhanden ist, wenn Dogus in einer "falschen" Reihenfolge installiert werden.

## [v7.2.6-2] - 2025-09-10
### Behoben
- Es wurde ein Problem behoben, bei dem der 'Federated Login' nicht mehr funktionierte.

## [v7.2.6-1] - 2025-08-26
### Anpassungen
- Upgrade CAS zu Version 7.2.6

## [v7.1.6-6] - 2025-08-14
### Behoben
- Es wurde ein Problem behoben, bei dem das Dogu eine spezifische Konfiguration nicht anwenden konnte.

## [v7.0.10-5] - 2025-08-14
### Behoben
- Es wurde ein Problem behoben, bei dem das Dogu eine spezifische Konfiguration nicht anwenden konnte.

## [v7.1.6-5] - 2025-08-13
### Behoben
- Abgelaufene Sitzungen, die aktiv bleiben werden entfernt, indem ein intervallbasierter Registry Cleaner konfiguriert wurde
    - Das Intervall kann mit dem Schlüssel `registry_cleaner/repeat-interval` in Sekunden konfiguriert werden (Standardwert: 2)

## [v7.0.10-4] - 2025-08-13
### Behoben
- Abgelaufene Sitzungen, die aktiv bleiben werden entfernt, indem ein intervallbasierter Registry Cleaner konfiguriert wurde
    - Das Intervall kann mit dem Schlüssel `registry_cleaner/repeat-interval` in Sekunden konfiguriert werden (Standardwert: 2)
    
## [v7.1.6-4] - 2025-07-28
### Behoben
- Die LogoutURL enthält die richtige FQDN, wenn diese über die globale Konfiguration geändert wird.

## [v7.1.6-3] - 2025-05-09
### Behoben
- Behebt das Problem bei der die CAS-3-SuccessView für Redmine unvollständig war und somit der Authtentifizierungsprozess fehl schlug.
- Beenden der OIDC-Session beim Abmelden
    - Wenn die Session beim Abmelden nicht beendet wurde, konnte das Benutzerprofil in der OIDC-Sitzung nicht aktualisiert werden, da eine "alte" Session mit dem "alten" Profil vorhanden war.
    - Dies führte dazu, dass eventuelle Änderungen des Benutzers (z.B. Benutzername oder Gruppenzuordnungen) nicht aktualisiert wurden.

## [v7.0.10-3] - 2025-05-09
### Behoben
- Beenden der OIDC-Session beim Abmelden
    - Wenn die Session beim Abmelden nicht beendet wurde, konnte das Benutzerprofil in der OIDC-Sitzung nicht aktualisiert werden, da eine "alte" Session mit dem "alten" Profil vorhanden war.
    - Dies führte dazu, dass eventuelle Änderungen des Benutzers (z.B. Benutzername oder Gruppenzuordnungen) nicht aktualisiert wurden.

## [v7.1.6-2] - 2025-05-08
### Behoben
- Unterstützung für Proxy-Ticket-Authentifizierung wiederhergestellt – Dogus wie SCM können sich nun wieder über Smeagol mittels CAS authentifizieren.

## [v7.1.6-1] - 2025-04-30
### Anpassungen
- Upgrade CAS zu einer neueren Version 7.1.6

## [v7.0.10-2] - 2025-04-23
### Anpassungen
- Die Verwendung von Speicher und CPU wurden für die Kubernetes-Multinode-Umgebung optimiert. 

## [v7.0.10-1] - 2025-04-17
### Anpassungen
- Upgrade CAS zu einer neueren Version 7.0.10.1

## [v7.0.8-14] - 2025-04-16
### Sicherheit
- [Fix CVE-2024-38821](https://nvd.nist.gov/vuln/detail/CVE-2024-38821) – Behebt eine unzureichende Absicherung von statischen Ressourcen bei WebFlux-Anwendungen
- [Fix CVE-2025-24813](https://nvd.nist.gov/vuln/detail/CVE-2025-24813) – Behebt eine Schwachstelle bei gleichzeitigen HTTP/2-Verbindungen
- [Fix OIDC WebAuthn Vulnerability](https://apereo.github.io/2025/04/11/oidc-webauthn-vuln/) – Behebt ein Problem, bei dem Benutzeraktionen im WebAuthn-Kontext nicht korrekt verifiziert wurden

## [v7.0.8-13] - 2025-04-07
- Der CAS-Start ist jetzt robuster bei ungesetzten oder leeren Konfigurationsschlüsseln.

## [v7.0.8-12] - 2025-03-12
- Bereinigung alter Service-Accounts aus der JSON-Registry vor der Erstellung eines neuen Service-Accounts

## Release 7.0.8-11
- Es wurde der CAS-Start robuster bei ungesetzten Konfigurationsschlüssel gestaltet.

## Release 7.0.8-10
- Bei der Anmeldung über eine delegierte Authentifizierung können jetzt `allowed_groups` und `initial_admin_usernames` konfiguriert werden.
  - `allowed_groups`: Gibt eine Liste von OIDC-Gruppen an, die sich mit delegierter Authentifizierung anmelden dürfen. Die Gruppen werden durch Komma getrennt. Eine leere Liste erlaubt den Zugang für alle.
  - `initial_admin_usernames`: Gibt eine Liste von Benutzernamen an, die der CES-Admin-Gruppe bei der ersten Anmeldung zugewiesen werden.

## Release 7.0.8-9
- Es wurde ein Problem behoben, bei dem das Dogu unter hoher Systemlast nicht mehr startet.

## Release 7.0.8-8
- Die Schaltfläche zum Aufdecken des Passworts wurde zur leichteren Bedienung in ein Checkbox umgewandelt.

## Release 7.0.8-7
- Es wurde ein technischer Fehler behoben, bei dem der Upgrade-Prozess unterbrochen wurde
- Es wurde ein technischer Fehler behoben, bei dem das Cockpit-Dopu unter bestimmten Bedinungen nicht augerufen werden konnte

## Release 7.0.8-6
- Invalide Anmeldedaten werden nicht mehr geloggt

## Release 7.0.8-5
- Das Dogu wurde intern auf eine JSON Registry umgestellt, wodurch sich die Logik zum Anlegen und Löschen von Service-Accounts geändert hat.
- Einheitliche Verwendung von Service-Accounts sowohl in einer Multinode- als auch Singlenode-Umgebung.

### Breaking Change
- Neu zu installierende Dogus müssen explizit die Erstellung eines Serviceaccounts im CAS über die dogu.json anfordern. Weitere Informationen hierfür finden Sie in der [Entwicklerdokumentation](https://github.com/cloudogu/dogu-development-docs/blob/main/docs/important/relevant_functionalities_de.md#authentifizierung)

## Release 7.0.8-4
- Bei der Anmeldung über eine delegierte Authentifizierung (durch einen OIDC-Provider) werden die Nutzer in den internen LDAP repliziert
    - Die replizierten Nutzer werden als "extern" gekennzeichnet und können, bis auf die Gruppenzuordnung, nicht editiert werden.

## Release 7.0.8-3
- Es wurde eine Anpassung gemacht, welche die Kompatibilität für Dogus erweitert, welche Open ID Connect nutzen.

## Release 7.0.8-2
- Es wurde ein technischer Fehler behoben der in Multinode-Umgebungen verhindert hat, dass Dogus mit Service-Accounts `cas` erreichbar sind.

## Release 7.0.8-1
Das Dogu bietet nun die CAS-Version 7.0.8 an. Die Release Notes von CAS finden Sie [in den CAS-Github-Releases](https://github.com/apereo/cas/releases/tag/v7.0.8).
- Die CAS-HTML-Seiten enthalten nun ein "lang"-Attribut um die Barrierefreiheit zu erhöhen.

## Release 7.0.5.1-8
- Die Cloudogu-eigenen Quellen werden von der MIT-Lizenz auf die AGPL-3.0-only relizensiert.

## Release 7.0.5.1-7
- Ein Dogu-Upgrade funktioniert nun besser in Cloudogu EcoSystem-Multinode-Instanzen ohne etcd

## Release 7.0.5.1-6
- Dieses Release behebt Fehler während des Dogu-Upgrades, die in den Versionen 7.0.5.1-4 and 7.0.5.1-5 eingeführt wurden

## Release 7.0.5.1-5
- Fehlende Übersetzungen wurden in diesem Release nachgereicht.

## Release 7.0.5.1-4
- In diesem Release ändert sich die Weise, wie andere Dogus Service-Accounts gegenüber dem CAS anlegen um einen reibungsloseren Betrieb in Cloudogu EcoSystem-Multinode-Instanzen zu gewährleisten.
- Dogu-Zustände, die während des Startens benötigt werden, finden aus Sicherheitsgründen nun in Volumes und nicht mehr im etcd statt. 

## Release 7.0.5.1-3
- Behebt Style-Probleme in der Anmeldemaske

## Release 7.0.5.1-2
- Das Design des Dogus wurde umgebaut, sodass es unserem neuen Theme entspricht
  - Dieses neue design ist in Kombination mit dem Whitelabeling-Dogu und der neuen Version vom Nginx (>=v1.26.1-5) komplett whitelabelbar.

## Release 7.0.5.1-1
- Das Dogu bietet nun die CAS-Version 7.0.5.1 an. Die Release Notes von CAS finden Sie [in den CAS-Github-Releases](https://github.com/apereo/cas/releases/tag/v7.0.5.1).
- Das Dogu bietet eine Funktionalität zur Blockierung wiederholt falscher Anmeldungen über einen definierten Zeitraum (throttling). 
- In der Vergangenheit insbes. mit der Einführung von CAS 7.x führte hier eine fehlerhafte Standardkonfiguration im Zusammenhang mit Dogu-internen Nutzern zu Sperrungen des gesamten Cloudogu EcoSystems. Dieser Fehler ist in dieser Version behoben worden. Hierbei wurden einige Dogu-Konfigurationsschlüssel zugunsten neuer Konfigurationsschlüssel eingeführt:
  - nicht mehr unterstützt:
    - `limit/max_numbers`
    - `limit/failure_store_time`
  - `limit/failure_threshold` konfiguriert nun die maximale Anzahl fehlerhafter Anmeldeversuche in einem Zeitraum, das `limit/range_seconds` in Sekunden konfiguriert
  - `limit/stale_removal_interval` konfiguriert den Zeitraum, den ein Aufräumjob im Hintergrund abwartet, bis er erneut startet, um nach veralteten Throttling-Einträgen zu suchen

## Release 7.0.4.1-2

- Das Dogu loggt nun im Debug-Loglevel keine Passwörter 
- Das Dogu bietet ein Security-Fix gegenüber der CAS-Dogu-Version 7.0.4.1-1 an. Die Release Notes von Redmine finden Sie [in den CAS-Github-Releases](https://github.com/apereo/cas/releases/tag/v7.0.4.1).
- In der Vergangenheit kam es vor, dass nach einer Umstellung auf das Debug-Loglevel Passwörter in einzelne Zeichen geteilt in den CAS-Logs auftauchten. Der Fehler ist in dieser Version behoben worden.
