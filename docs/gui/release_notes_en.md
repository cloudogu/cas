# Release Notes

Below you will find the release notes for CAS-Dogu.

Technical details on a release can be found in the corresponding [Changelog](https://docs.cloudogu.com/en/ecosystem/operations-manual/dogus/cas/changelog).

## [Unreleased]

## [v8.0.7-1] - 2026-12-31
### Security
- Update Apereo CAS to 8.0.7 (advisories from [2026-12-17](https://apereo.github.io/2026/12/17/vuln/) and [2026-12-30](https://apereo.github.io/2026/12/30/vuln/))

## [v8.0.5-4] - 2026-12-30
### Fixed
- Many concurrent logins no longer cause all further logins to hang until CAS is restarted

## [v8.0.5-3] - 2026-12-16
### Changed
- The documentation of old version was removed. References to Classic CES were replaced by MN CES.

## [v8.0.5-2] - 2026-12-15
### Fixed
- Login no longer fails with the error "400 – Request header is too large" when the browser sends many cookies from other dogus

## [v8.0.5-1] - 2026-12-08
### Security
- Update Apereo CAS to 8.0.5

## [v8.0.3-5] - 2026-11-27
### Fixed
- send different mails for technical accounts and personal access tokens
- the activation of multifactor authentication is now configured via global config

## [v8.0.3-4] - 2026-11-25
### Fixed
- XSS-Issue for multi factor authentication fixed

## [v8.0.3-3] - 2026-11-25
### Security
- Fix vulnerability [CVE-2026-59414](https://nvd.nist.gov/vuln/detail/CVE-2026-59414)
- Fix vulnerability [CVE-2026-59378](https://nvd.nist.gov/vuln/detail/CVE-2026-59378)
- Fix vulnerability [CVE-2026-59273](https://nvd.nist.gov/vuln/detail/CVE-2026-59273)

## [v8.0.3-2] - 2026-11-24
### Added
- CAS now emails owners 30, 14, and 7 days before their access key or technical account expires, with a final reminder one day before expiration.

## [v8.0.3-1] - 2026-11-19
### Changed
- CAS has been updated to version v8.0.3

### Security
- Use Alpine repositories of base image instead of pinned ones

## [v8.0.2-11] - 2026-11-12
### Fixed
- Fixed translations in two-factor authentication ui workflow

### Added
- added documentation for two-factor authentication


## [v8.0.2-10] - 2026-11-02
### Changed
- Two-factor authentication (2FA) using an authenticator app is now available as a fully supported feature.

## [v8.0.2-9] - 2026-10-28
### Security
- [#390] The keys used to secure two-factor authentication are now stored encrypted in the Dogu configuration.

## [v8.0.2-8] - 2026-10-23
- Only technical changes were made in preparation for integrating CAS into the LOP-IdP component.

## [v8.0.2-7] - 2026-10-13
### Changed
- Users that are created from federated logins are now regularly synced with the federated login provider to prevent
  them from using PATs after their deletion.
- Added API to validate personal access tokens without actual CAS login

### Added
## [v8.0.2-6] - 2026-10-09
- Added API to validate personal access tokens without actual CAS login

## [v8.0.2-5] - 2026-10-05
### Changed
- CAS has been updated to version v8.0.2

## [v8.0.2-4] - 2026-09-28
### Fixed
- Prevent users from logging into the ui with their generated pats.

## [v8.0.2-3] - 2026-09-24
- We have only made technical changes. You can find more details in the changelogs.

## [v8.0.2-2] - 2026-09-21
### Fixed
- Fixed an issue where OIDC clients with strict token validation rejected the login with "Self signed JWK header is not valid".

## [v8.0.2-1] - 2026-09-10
### Added
- PAT API and Authentication

## [v8.0.1-1] - 2026-09-08
### Changed
- Upgrade CAS to v8.0.1

## [v7.3.7-5] - 2026-09-03
### Security
- Upgrade Tomcat from 11.0.22 to 11.0.25, mitigating 19 CVEs

### Added
- The technical requirements for the implementation of personal access tokens have been established.

## [v7.3.7-4] - 2026-07-24
### Fixed
- Added an error message when the Dogu is started with duplicate keys in the `config/_global/certificate/additional/toc` configuration

## [v7.3.7-3] - 2026-07-10
### Fixed
- Fixed an issue where password-reset e-mails were not delivered for internal e-mail addresses without a public top-level domain (e.g. `admin@ces.local`).

### Security
- Fixed [CVE-2026-22732](https://nvd.nist.gov/vuln/detail/CVE-2026-22732), [CVE-2026-40477](https://nvd.nist.gov/vuln/detail/CVE-2026-40477), [CVE-2026-40478](https://nvd.nist.gov/vuln/detail/CVE-2026-40478), [CVE-2026-41901](https://nvd.nist.gov/vuln/detail/CVE-2026-41901) and [CVE-2025-14813](https://nvd.nist.gov/vuln/detail/CVE-2025-14813).

## [v7.3.7-2] - 2026-07-02
- This release fixes an issue with the deletion dialog of a multifactor device.

## [v7.3.7-1] - 2026-06-25
- Upgrade CAS to v7.3.7
- When prompted to change the password, the current password must now be entered again for security reasons.
- Multi-factor authentication now requires entering a token or scratch code to delete a two-factor device.
  - Note: An incorrect entry of this token leads to an error log in Cas

## [v7.2.7-20] - 2026-06-24
- Only technical changes were made in preparation for integrating CAS into the LOP-IdP component.

## [v7.2.7-19] - 2026-06-03
- Fixed an issue where the CAS integration tests failed in multinode environments.

## [v7.2.7-18] - 2026-06-02
### Security
- Fix vulnerability [CVE-2026-31789](https://nvd.nist.gov/vuln/detail/CVE-2026-31789)

## [v7.2.7-17] - 2026-05-28
- Removed obsolete blueprint operator stop function in Jenkins pipeline.

## [v7.2.7-16] - 2026-05-12
- Fixed an issue where the java heap memory was too low although the pod's memory request was big enough.
  This sometimes caused a java heap memory error.

## [v7.2.7-15] - 2026-04-17
- Only technical changes were made in preparation for integrating CAS into the LOP-IdP component.

## [v7.2.7-14] - 2026-04-10
- Only technical changes were made in preparation for integrating CAS into the LOP-IdP component.

## [v7.2.7-13] - 2026-04-07
- This release enables the Service-Registration-API when used as Multinode component.
- Nothing changes when used as dogu.

## [v7.2.7-12] - 2026-03-26
### Changed
- Only technical changes were made in preparation for integrating CAS into the LOP-IdP component.

## [v7.2.7-11] - 2026-03-26
### Fixed
- Fixed an issue where capitalized fqdns were problematic in some dogu authentication flows.

## [v7.2.7-10] - 2026-03-10
### Fixed
- Fixed an issue where back-channel logouts from local clusters were not possible.
  - Local URLs, such as *.localhost and *.localdomain, can be allowed with the `allow_local_urls` key.

## [v7.2.7-9] - 2026-03-06
### Added
- Experimental two-factor authentication support with TOTP
  - see the [documentation](../operations/two_factor_authentication_en.md) for more details

## [v7.2.7-8] - 2026-02-19
### Fixed
- The Release fixes an issue with the local config volume in a k8s cluster.

## [v7.2.7-7] - 2026-02-12
### Security
- fixed [CVE-2025-61732](https://avd.aquasec.com/nvd/2026/CVE-2025-61732) und [CVE-2025-68121](https://avd.aquasec.com/nvd/2026/CVE-2025-68121).

## [v7.2.7-6] - 2026-01-29
### Security
- fixed [cve-2025-15467](https://avd.aquasec.com/nvd/2025/cve-2025-15467/)

## [v7.2.7-5] - 2025-11-26
- Updated default settings for java heap size, memory request and memory limit. 

## [v7.2.7-4] - 2025-10-27
- This release fixes an upgrade error in environments that use an external directory service rather than an LDAP dogu.

## [v7.2.7-3] - 2025-10-23
### Behoben
- Fixed an issue where conflicting Spring-Boot versions were present.

## [v7.2.7-2] - 2025-10-17
### Security
- Fix CVE-2025-41232 - Fixed a Spring Security issue that could allow unauthorized access.

## [v7.2.7-1] - 2025-10-06
### Changed
- Upgraded CAS to 7.2.7

## [v7.2.6-3] - 2025-09-18
### Changed
- Made "ldap" a non-optional dependency to avoid not having a ldap-service-account when dogus are installed in a "wrong" order.

## [v7.2.6-2] - 2025-09-10
### Fixed
- Fixed an issue where the OIDC login didn't work anymore.

## [v7.2.6-1] - 2025-08-26
### Changed
- Upgrade CAS to version 7.2.6

## [v7.1.6-6] - 2025-08-14
### Fixed
- Fixed an issue where the Dogu could not apply a specific configuration.

## [v7.0.10-5] - 2025-08-14
### Fixed
- Fixed an issue where the Dogu could not apply a specific configuration.

## [v7.1.6-5] - 2025-08-13
### Fixed
- Remove expired sessions that stay active by configuring an interval-based registry cleaner
  -  The interval can be configured with the `registry_cleaner/repeat-interval`-Key in seconds (default-value: 2)

## [v7.0.10-4] - 2025-08-13
### Fixed
- Remove expired sessions that stay active by configuring an interval-based registry cleaner
  - The interval can be configured with the `registry_cleaner/repeat-interval`-Key in seconds (default-value: 2)

## [v7.1.6-4] - 2025-07-28
### Fixed
- The LogoutURL contains the correct FQDN if it is changed via the global configuration.

## [v7.1.6-3] - 2025-05-09
### Fixed
- Fix CAS 3 success view for Redmine missing formattedAttributes due to overwritten view and incomplete model
- Fix destroying the oidc-session on logout
    - When the session was not destroyed on logout the user-profile was cached and the user was not updated in the OIDC-session.
    - This caused that possible changes of the user (like username or group assignments) were not updated

## [v7.0.10-3] - 2025-05-09
### Fixed
- Fix destroying the oidc-session on logout
    - When the session was not destroyed on logout the user-profile was cached and the user was not updated in the OIDC-session.
    - This caused that possible changes of the user (like username or group assignments) were not updated

## [v7.1.6-2] - 2025-05-08
### Fixed
- Restored support for proxy ticket authentication, allowing Dogus like SCM to authenticate via Smeagol using CAS.

## [v7.1.6-1] - 2025-04-30
### Changed
- Upgrade CAS to version 7.1.6

## [v7.0.10-2] - 2025-04-23
### Changed
- Usage of memory and CPU was optimized for the Kubernetes Mutlinode environment. 

## [v7.0.10-1] - 2025-04-17
### Changed
- Upgrade CAS to version 7.0.10.1

## [v7.0.8-14] - 2025-04-16
### Security
- [Fix CVE-2024-38821](https://nvd.nist.gov/vuln/detail/CVE-2024-38821) – Spring Security Authorization Bypass in WebFlux
- [Fix CVE-2025-24813](https://nvd.nist.gov/vuln/detail/CVE-2025-24813) – Apache Tomcat: HTTP/2 stream handling vulnerability
- [Fix OIDC WebAuthn Vulnerability](https://apereo.github.io/2025/04/11/oidc-webauthn-vuln/) –   OIDC-Backchannel Authentication with WebAuthn could allow privilege escalation under specific circumstances  

## [v7.0.8-13] - 2025-04-07
- Makes the CAS start-up more robust against unset or empty configuration keys.

## [v7.0.8-12] - 2025-03-12
- Cleanup old service-accounts from JSON-registry before creating a new service-account

## Release 7.0.8-11
- Makes the CAS start-up more robust against unset configuration keys.

## Release 7.0.8-10
- When logging in via delegated authentication, `allowed_groups` and `initial_admin_usernames` can now be configured.
  - `allowed_groups`: Specifies a list of OIDC groups that are allowed to log on with delegated authentication. The groups are separated by commas. An empty list allows access for all.
  - `initial_admin_usernames`: Specifies a list of usernames that are assigned to the CES admin group at the first login.

## Release 7.0.8-9
- Fixed a problem where the Dogu does not start under high system load.

## Release 7.0.8-8
- The button for revealing the password has been converted into a checkbox for better operation.

## Release 7.0.8-7
- Fixed a technical bug where the upgrade process was interrupted
- Fixed a technical bug where the cockpit dogu could not be called under certain conditions

## Release 7.0.8-6
- Invalid login data are no longer logged

## Release 7.0.8-5
- The Dogu has been internally converted to a JSON registry, which has changed the logic for creating and deleting service accounts.
- Consistent use of service accounts in both multinode and singlenode environments.

### Breaking Change
- Newly installed dogus must explicitly request the creation of a service account in the CAS via dogu.json. Further information on this can be found in the [developer documentation](https://github.com/cloudogu/dogu-development-docs/blob/main/docs/important/relevant_functionalities_en.md#authentifizierung)

## Release 7.0.8-4
- When logging in via delegated authentication (using an OIDC provider), the users are replicated in the embedded LDAP
    - The replicated users are marked as “external” and cannot be edited, except for the group assignments.

## Release 7.0.8-3
- An adjustment has been made that extends compatibility for Dogus that use Open ID Connect.

## Release 7.0.8-2
- Resolved a technical issue in multinode environment, that caused that dogus with service accounts `cas` are not available.

## Release 7.0.8-1
- The Dogu now offers the CAS version 7.0.8. The release notes of CAS can be found [in the CAS Github releases](https://github.com/apereo/cas/releases/tag/v7.0.8).
- The CAS HTML pages now contain a “lang” attribute to increase accessibility.

## Release 7.0.5.1-8
- Relicense own code to AGPL-3.0-only.

## Release 7.0.5.1-7
- A Dogu upgrade now works better in Cloudogu EcoSystem multinode instances without etcd

## Release 7.0.5.1-6
- This release fixes bugs introduced in versions 7.0.5.1-4 and 7.0.5.1-5 that occurred during the Dogu upgrade

## Release 7.0.5.1-5
- Missing translations were added in this release.

## Release 7.0.5.1-4
- This release changes the way other Dogus service accounts create against the CAS to ensure smoother operation in Cloudogu EcoSystem multinode instances.
- Dogu states needed during startup are now held in volumes and no longer in etcd for security reasons.

## Release 7.0.5.1-3
- Fixes style issues in the login screen

## Release 7.0.5.1-2

- The design of the Dogus has been redesigned to match our new theme
    - This new design is completely whitelabelable in combination with the whitelabeling-Dogu and the new version of Nginx (>=v1.26.1-5).
  
## Release 7.0.5.1-1

- The Dogu now offers the CAS version 7.0.5.1. The release notes of CAS can be found [in the CAS Github releases](https://github.com/apereo/cas/releases/tag/v7.0.5.1).
- The Dogu offers a functionality for blocking repeated incorrect logins over a defined period of time (throttling).
- In the past, especially with the introduction of CAS 7.x, a faulty standard configuration in connection with Dogu-internal users led to blocking of the entire Cloudogu EcoSystem. This bug has been fixed in this version. Some Dogu configuration keys have been replaced by new configuration keys:
   - no longer supported:
     - `limit/max_numbers`
     - `limit/failure_store_time`
   - `limit/failure_threshold` now configures the maximum number of failed login attempts in a time period, which `limit/range_seconds` configures in seconds
   - `limit/stale_removal_interval` configures the time a cleanup job waits in the background until it restarts to search for obsolete throttling entries

## Release 7.0.4.1-2

- The dogu now no longer log passwords in the debug log level
- The Dogu offers a security fix for the CAS dogu version 7.0.4.1-1. The Redmine release notes can be found [in the CAS Github releases](https://github.com/apereo/cas/releases/tag/v7.0.4.1).
- In the past, passwords were split into individual characters in the CAS logs after switching to the debug log level. This bug has been fixed in this version.
