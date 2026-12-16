# Configure Standalone CAS

The CES configuration defines the legal links for the imprint, terms of service, and privacy policy, as well as
the message shown when a user clicks **Forgot password**. The CAS Dogu reads these values at startup.

When building and running CAS as a standalone app outside CES, configure the legal links and the forgot-password
message in `app/src/main/resources/custom_messages.properties`. The file supports the following keys:

- `legal.url.terms.of.service` - Defines the URL for the terms of service.
- `legal.url.imprint` - Defines the URL for the imprint.
- `legal.url.privacy.policy` - Defines the URL for the privacy policy
- `forgot.password.text` - Defines the message shown when the user clicks **Forgot password**.

A sample `custom_messages.properties` looks like this:
```
legal.url.terms.of.service=https://platform.cloudogu.com/de/legal/terms/
legal.url.imprint=https://platform.cloudogu.com/de/legal/imprint/
legal.url.privacy.policy=https://platform.cloudogu.com/de/legal/privacy/
forgot.password.text=Contact your admin
```

## Troubleshooting

### Java compiler level does not match the version of the installed Java project
CAS uses Gradle, which has its own SDK setting in IntelliJ. If IntelliJ reports a version mismatch,
select a Java 25 SDK for the Gradle JVM under **Settings > Build, Execution, Deployment > Build Tools > Gradle**.
![configure sdk for gradle](figures/gradle_java_sdk.png)
