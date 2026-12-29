########################################################################################################################
# General server configuration
# Properties: https://apereo.github.io/cas/6.3.x/configuration/Configuration-Properties.html#cas-server
# ----------------------------------------------------------------------------------------------------------------------
cas.server.name=https://{{ .Config.Get "normalized_fqdn" }}
cas.server.prefix=${cas.server.name}/cas

# This property is very important. If this is not set to 0, the whole dogu can crash when ldap is not available
ces.ldap-pool-size=0

# Unique CAS node name
# host.name is used to generate unique Service Ticket IDs and SAMLArtifacts. This is usually set to the specific
# hostname of the machine running the CAS node, but it could be any label so long as it is unique in the cluster.
host.name=cas.{{ .GlobalConfig.Get "domain" }}
########################################################################################################################

########################################################################################################################
# Logging configuration
# Configuration guide: https://apereo.github.io/cas/6.3.x/logging/Logging.html
# Properties: https://apereo.github.io/cas/6.3.x/configuration/Configuration-Properties.html#logging
# ----------------------------------------------------------------------------------------------------------------------
logging.config=file:/etc/cas/config/log4j2.xml
########################################################################################################################

########################################################################################################################
# Email configuration
# https://apereo.github.io/cas/6.5.x/notifications/Sending-Email-Configuration.html
#------------------------------------------------------------------------------------------------------------------------
spring.mail.host=postfix
spring.mail.port=25
spring.mail.protocol=smtp
########################################################################################################################

########################################################################################################################
# API-Endpoint configuration for Health and RegisteredServices
# Health: https://apereo.github.io/cas/7.0.x/monitoring/actuators/Actuator-Endpoint-Health.html#casendppointpropshealth
# RegisteredServices: https://apereo.github.io/cas/7.3.x/services/Service-Management.html#actuator-endpoints
# ----------------------------------------------------------------------------------------------------------------------
{{ if eq (.Env.Get "RUNTIME_MODE") "component" }}
management.endpoints.web.exposure.include=health,registeredServices
{{ else }}
### management.endpoints.web.exposure.include=health
{{ end }}
management.endpoint.health.probes.enabled=true
management.endpoint.health.show-details=ALWAYS
management.endpoint.health.access=unrestricted
cas.monitor.endpoints.endpoint.health.access=ANONYMOUS
cas.monitor.endpoints.form-login-enabled=false

{{ if eq (.Env.Get "RUNTIME_MODE") "component" }}
management.endpoint.registeredServices.enabled=true
cas.monitor.endpoints.endpoint.registeredServices.access=AUTHENTICATED
spring.security.user.name={{ .Env.Get "ACTUATOR_AUTH_USERNAME" }}
spring.security.user.password={{ .Env.Get "ACTUATOR_AUTH_PASSWORD" }}
{{ else }}
management.endpoint.registeredServices.enabled=false
{{ end }}


########################################################################################################################


########################################################################################################################
# LDAP
# Configuration guide: https://apereo.github.io/cas/6.3.x/installation/LDAP-Authentication.html
# Properties: https://apereo.github.io/cas/6.3.x/configuration/Configuration-Properties.html#ldap-authentication
#             https://apereo.github.io/cas/6.3.x/configuration/Configuration-Properties-Common.html#ldap-connection-settings
#             https://apereo.github.io/cas/6.3.x/configuration/Configuration-Properties-Common.html#connection-strategies
#             https://apereo.github.io/cas/6.3.x/configuration/Configuration-Properties-Common.html#ldap-authenticationsearch-settings
#             https://apereo.github.io/cas/6.3.x/configuration/Configuration-Properties-Common.html#ldap-ssl-trust-managers
# ----------------------------------------------------------------------------------------------------------------------

#========================================
# General properties
#========================================
cas.authn.ldap[0].ldap-url={{ .Env.Get "LDAP_PROTOCOL" }}://{{ .Config.Get "ldap/host"}}:{{ .Config.Get "ldap/port"}}

# Manager DN for authenticated searches
cas.authn.ldap[0].bind-dn={{ .Env.Get "LDAP_BIND_DN" }}

# Manager password for authenticated searches
{{ if eq (.Env.Get "RUNTIME_MODE") "component" }}
cas.authn.ldap[0].bind-credential={{ .Env.Get "LDAP_PASSWORD" }}
{{ else if eq (.Config.Get "ldap/ds_type") "external" }}
cas.authn.ldap[0].bind-credential={{ .Config.GetAndDecrypt "ldap/password" }}
{{ else if eq (.Config.Get "ldap/ds_type") "embedded" }}
cas.authn.ldap[0].bind-credential={{ .Config.GetAndDecrypt "sa-ldap/password" }}
{{ end }}

# LDAP connection timeout (ISO-8601 duration, CAS reads plain numbers as seconds)
cas.authn.ldap[0].connect-timeout=PT3S

# Whether to use StartTLS
cas.authn.ldap[0].use-start-tls={{ .Env.Get "LDAP_STARTTLS" }}

# Check givenName & surname for empty strings. Older ces-setup versions did write empty strings for these attributes in the cas-config.
{{ $attributeGivenName := .Config.GetOrDefault "ldap/attribute_given_name" "givenName" }}
{{ if eq $attributeGivenName "" }}
  {{ $attributeGivenName = "givenName" }}
{{ end }}
{{ $attributeSurname := .Config.GetOrDefault "ldap/attribute_surname" "sn" }}
{{ if eq $attributeSurname "" }}
  {{ $attributeSurname = "sn" }}
{{ end }}

cas.authn.ldap[0].principal-attribute-id={{ .Config.Get "ldap/attribute_id"}}
cas.authn.ldap[0].principal-attribute-list={{ .Config.Get "ldap/attribute_id"}}:username,cn,{{ .Config.Get "ldap/attribute_mail"}}:mail,{{ $attributeGivenName}}:givenName,{{ $attributeSurname}}:surname,displayName,{{ .Config.Get "ldap/attribute_group"}}:groups
cas.authn.attributeRepository.ldap[0].attributes.groups={{ .Config.Get "ldap/attribute_group"}}

#========================================
# LDAP connection pool configuration
#========================================
# This property is very important. If this is not set to 0, the whole dogu can crash when ldap is not available
cas.authn.ldap[0].min-pool-size=${ces.ldap-pool-size}
cas.authn.ldap[0].max-pool-size=10
cas.authn.ldap[0].validate-on-checkout=false
cas.authn.ldap[0].validate-periodically=true

# Amount of time to block on pool exhausted condition before giving up
# (ISO-8601 duration, CAS reads plain numbers as seconds)
cas.authn.ldap[0].block-wait-time=PT3S

# Frequency of connection validation in seconds
# Only applies if validatePeriodically=true
cas.authn.ldap[0].validate-period=300

# Attempt to prune connections every N seconds
cas.authn.ldap[0].prune-period=300

# Maximum amount of time an idle connection is allowed to be in
# pool before it is liable to be removed/destroyed
cas.authn.ldap[0].idle-time=600

#========================================
# Authentication
#========================================
cas.authn.ldap[0].type=AUTHENTICATED

# Base DN of users to be authenticated
cas.authn.ldap[0].base-dn={{ .Env.Get "LDAP_BASE_DN" }}

# Search filter used for configurations that require searching for DNs
cas.authn.ldap[0].search-filter={{ .Env.Get "LDAP_SEARCH_FILTER" }}

# member search settings

# This property is very important. If this is not set to 0, the whole dogu can crash when ldap is not available
cas.authn.attributeRepository.ldap[0].min-pool-size=${ces.ldap-pool-size}

# settings for ldap group search by member
# base dn for group search e.g.: o=ces.local,dc=cloudogu,dc=com
cas.authn.attributeRepository.ldap[0].attributes.baseDn={{ .Config.GetOrDefault "ldap/group_base_dn" ""}}

# search filter for group search {0} will be replaced with the dn of the user
# e.g.: (member={0})
# if this property is empty, group search by member will be skipped
cas.authn.attributeRepository.ldap[0].attributes.searchFilter={{ .Config.GetOrDefault "ldap/group_search_filter" ""}}

# name attribute of groups e.g.: cn
cas.authn.attributeRepository.ldap[0].attributes.attribute.name={{ .Config.GetOrDefault "ldap/group_attribute_name" ""}}

# LDAP ssl trust manager: ANY | DEFAULT
cas.authn.ldap[0].trust-manager={{ .Env.Get "LDAP_TRUST_MANAGER" }}

# Enable (=true)/Disable (=false) static users
cas.authn.accept.enabled=false

# Disable LdapAuthenticationConfiguration-Bean to suppress registration of the LDAP Authentication handler of the cas.
# We use and register our own LDAP authentication handler by extending the LDAP authentication handler from the CAS.
# https://apereo.github.io/cas/6.3.x/configuration/Configuration-Management-Extensions.html#exclusions
# spring.autoconfigure.exclude=org.apereo.cas.config.LdapAuthenticationConfiguration,org.apereo.cas.config.LdapPasswordManagementConfiguration

{{ if eq (.Config.Get "ldap/ds_type") "embedded"}}
#========================================
# Password management (pm)
# https://apereo.github.io/cas/6.5.x/password_management/Password-Management.html
#========================================
# General properties for password management
cas.authn.pm.core.enabled=true
cas.authn.pm.core.password-policy-pattern={{ .Env.Get "PASSWORD_POLICY_PATTERN" }}

# Properties for the connection to LDAP (required for changing the password of a user in LDAP)
cas.authn.pm.ldap[0].type=GENERIC

# This property is very important. If this is not set to 0, the whole dogu can crash when ldap is not available
cas.authn.pm.ldap[0].min-pool-size=${ces.ldap-pool-size}
cas.authn.pm.ldap[0].ldap-url=${cas.authn.ldap[0].ldap-url}
cas.authn.pm.ldap[0].base-dn=${cas.authn.ldap[0].base-dn}
cas.authn.pm.ldap[0].search-filter=${cas.authn.ldap[0].search-filter}

cas.authn.pm.ldap[0].bind-dn=${cas.authn.ldap[0].bind-dn}
cas.authn.pm.ldap[0].bind-credential=${cas.authn.ldap[0].bind-credential}

# Properties for sending an e-mail with a link to the CAS for changing the password
cas.authn.pm.reset.mail.attribute-name={{ .Config.Get "ldap/attribute_mail"}}
cas.authn.pm.reset.mail.from={{ .Config.GetOrDefault "mail_sender" "cas.dogu@cloudogu.com"}}
cas.authn.pm.reset.mail.subject={{ .Config.GetOrDefault "password_management/reset_password_subject" "Reset password"}}
cas.authn.pm.reset.mail.text={{ .Config.GetOrDefault "password_management/reset_password_text" "Hello!\\n\\nSomeone has just requested to change the login details of your CES account. If it was you, please follow the link below to reset them.\\n${url}\\n\\nThis link will expire in 15 minutes.\\n\\nIf you do not wish to reset your credentials, simply ignore this message and nothing will change."}}
cas.authn.pm.reset.expiration=PT15M
cas.authn.pm.reset.security-questions-enabled=false
########################################################################################################################
{{ end }}

########################################################################################################################
# Throttling
# Configuration guide: https://apereo.github.io/cas/7.0.x/authentication/Configuring-Authentication-Throttling.html
# Properties: https://apereo.github.io/cas/7.0.x/authentication/Configuring-Authentication-Throttling.html#failure-throttling
# ----------------------------------------------------------------------------------------------------------------------
{{ $failureThreshold := .Config.GetOrDefault "limit/failure_threshold" "500" }}
{{ if ne $failureThreshold "0" }}
# Authentication Failure Throttling
# Username parameter to use in order to extract the username from the request.
cas.authn.throttle.core.username-parameter=username
cas.authn.throttle.core.app-code=CAS
cas.authn.throttle.failure.code=AUTHENTICATION_FAILED
# The failure threshold rate is calculated as: threshold / range-seconds
cas.authn.throttle.failure.threshold={{ $failureThreshold }}
cas.authn.throttle.failure.range-seconds={{ .Config.GetOrDefault "limit/range_seconds" "10"}}
# The throttled account will be locked out for this many seconds
cas.authn.throttle.failure.throttle-window-seconds={{ .Config.GetOrDefault "limit/lock_time" "600"}}

# Configure clean-up of stale throttle attempts from the in-memory map
cas.authn.throttle.schedule.enabled=true
# wait x seconds to start with cleaning old throttle attempts
cas.authn.throttle.schedule.start-delay=PT10S
# define an interval of x seconds after which stale throttle attempts are removed from the in-memory map
cas.authn.throttle.schedule.repeat-interval=PT{{ .Config.GetOrDefault "limit/stale_removal_interval" "60"}}S
{{ end }}
########################################################################################################################

########################################################################################################################
# Ticket Registry Cleaner
# A background cleaner process is automatically scheduled to scan the chosen registry implementation periodically and
# remove expired records based on configured threshold parameters.
# Configuration guide: https://apereo.github.io/cas/7.0.x/ticketing/Ticket-Registry-Cleaner.html
# ----------------------------------------------------------------------------------------------------------------------
cas.ticket.registry.cleaner.schedule.enabled=true
# define an interval of x seconds after which the registry should be cleaned
cas.ticket.registry.cleaner.schedule.repeat-interval=PT{{ .Config.GetOrDefault "registry_cleaner/repeat-interval" "2"}}S
# wait x seconds to start with cleaning the registry
cas.ticket.registry.cleaner.schedule.start-delay=PT0S
########################################################################################################################

########################################################################################################################
# Timeouts
# Configuration guide: https://apereo.github.io/cas/6.3.x/ticketing/Configuring-Ticket-Expiration-Policy.html#timeout
# Properties: https://apereo.github.io/cas/6.3.x/configuration/Configuration-Properties.html#default
# ----------------------------------------------------------------------------------------------------------------------
cas.ticket.tgt.primary.max-time-to-live-in-seconds={{ .Config.GetOrDefault "session_tgt/max_time_to_live_in_seconds" "50400"}}
cas.ticket.tgt.primary.time-to-kill-in-seconds={{ .Config.GetOrDefault "session_tgt/time_to_kill_in_seconds" "18000"}}
########################################################################################################################

########################################################################################################################
# Ticket Expiration Policies
# Configuration guide: https://apereo.github.io/cas/6.6.x/ticketing/Configuring-Ticket-Expiration-Policy.html#ticket-granting-ticket-policies
# Properties: https://apereo.github.io/cas/6.6.x/ticketing/Configuring-Ticket-Expiration-Policy.html#default
# ----------------------------------------------------------------------------------------------------------------------
# service-tracking-policy=ALL means all STs and PTs are stored, not just the most recent one, so
# there can be more than one valid ST / PT per service
cas.ticket.tgt.core.service-tracking-policy=ALL
########################################################################################################################

########################################################################################################################
# OIDC - Provider Mode
# Configuration guide:
# Properties: https://apereo.github.io/cas/7.0.x/integration/Delegate-Authentication-Generic-OpenID-Connect.html
# ----------------------------------------------------------------------------------------------------------------------
{{ if eq (.Config.Get "oidc/enabled") "true"}}
cas.authn.pac4j.oidc[0].generic.enabled=true

### path to the discovery url of the provider
ces.delegation.oidc.clients[0].discovery-uri={{ .Config.GetOrDefault "oidc/discovery_uri" ""}}

### name and secret for the client to identify itself by the provider
ces.delegation.oidc.clients[0].client-id={{ .Config.Get "oidc/client_id"}}
{{ if eq (.Env.Get "RUNTIME_MODE") "component" }}
ces.delegation.oidc.clients[0].client-secret={{ .Env.Get "OIDC_CLIENT_SECRET"}}
{{ else }}
ces.delegation.oidc.clients[0].client-secret={{ .Config.GetAndDecrypt "oidc/client_secret"}}
{{ end }}

### required configuration
ces.delegation.oidc.clients[0].client-authentication-method=client_secret_basic
cas.authn.pac4j.oidc[0].generic.use-nonce=true

### Max clock skew
cas.authn.pac4j.oidc[0].generic.max-clock-skew=5

### the client name used to identify the client in the cas application
ces.delegation.oidc.clients[0].client-name={{ .Config.Get "oidc/display_name"}}

### perform automatic redirects to the configured provider when a user logs into the cas
cas.authn.pac4j.oidc[0].generic.auto-redirect-type={{if eq (.Config.Get "oidc/optional") "true"}}NONE{{else}}CLIENT{{end}}

### information that are supposed to be contained in the responses of the OIDC provider
cas.authn.pac4j.oidc[0].generic.scope={{ .Config.Get "oidc/scopes"}}
cas.authn.pac4j.oidc[0].generic.response-type=code

### preferred algorithm to use for the open id connect jwt tokens
ces.delegation.oidc.clients[0].preferred-jws-algorithm=RS256

### the attribute that should be used as the principal id
ces.delegation.oidc.clients[0].principal-id-attribute={{ .Config.GetOrDefault "oidc/principal_attribute" ""}}

### redirect back to the ces after successful logout
ces.delegation.oidc.redirect-uri={{ .Config.GetOrDefault "oidc/redirect_uri" "" }}

### attribute mapping
ces.delegation.oidc.attributeMapping={{ .Config.Get "oidc/attribute_mapping"}}

### allowed groups - group-names that are allowed to login
ces.delegation.oidc.allowedGroups={{ .Config.GetOrDefault "oidc/allowed_groups" ""}}

### admin usernames - usernames that will be assigned the admin-group
ces.delegation.oidc.initialAdminUsernames={{ .Config.GetOrDefault "oidc/initial_admin_usernames" ""}}
ces.delegation.oidc.adminGroups={{ .GlobalConfig.GetOrDefault "admin_group" "cesAdmin"}},{{ .GlobalConfig.GetOrDefault "manager_group" "cesManager"}}
{{ end }}


#logging.level.org.apereo.cas.web.flow=DEBUG
#logging.level.org.apereo.cas.support.pac4j=DEBUG
#logging.level.org.pac4j=DEBUG
#logging.level.org.apereo.cas.support.pac4j.web=TRACE
#ces.delegation.oidc.clients[0].discovery-uri=https://login.microsoftonline.com/common/v2.0/.well-known/openid-configuration
#ces.delegation.oidc.clients[0].client-id=YOUR-MICROSOFT-CLIENT-ID
#ces.delegation.oidc.clients[0].client-secret=YOUR-MICROSOFT-CLIENT-SECRET
#ces.delegation.oidc.clients[0].client-name=microsoft
########################################################################################################################

########################################################################################################################
# OIDC+OAuth2 - Client Mode
# Configuration guide:
# OIDC Properties: https://apereo.github.io/cas/6.3.x/configuration/Configuration-Properties.html#openid-connect
# OAuth2 Properties: https://apereo.github.io/cas/6.3.x/configuration/Configuration-Properties.html#oauth2
# ----------------------------------------------------------------------------------------------------------------------
# OIDC
# assigns the issuer of oidc correctly
cas.authn.oidc.core.issuer=${cas.server.prefix}/oidc
# ----------------------------------------------------------------------------------------------------------------------
# OAuth2
# Time for the code to expire
cas.authn.oauth.code.timeToKillInSeconds=30
cas.authn.oauth.code.numberOfUses=1
# Access Token (Session) is valid for 1 day (= 86000 seconds)
cas.authn.oauth.accessToken.timeToKillInSeconds=86000
cas.authn.oauth.accessToken.maxTimeToLiveInSeconds=86000

# https://apereo.github.io/cas/7.0.x/authentication/OIDC-Authentication-TokenExpirationPolicy.html#id-tokens
cas.authn.oidc.id-token.include-id-token-claims=false

# Store pac4j session data (OAuth server: pac4jRequestedUrl; delegated OIDC client: state/nonce) in the
# local HTTP session instead of the ticket-registry-backed distributed session store.
# CAS 7.3 enables distributed session replication by default (replicate-sessions=true). The distributed
# store writes a cookie ("DISSESSIONOauthOidcServerSupport" for the OAuth/OIDC server, "DISSESSIONAuthnDelegation"
# for delegated authentication) whose value is the compound "TST-<id>@<clientIP>@<userAgent>". The user-agent
# contains spaces/parentheses, making it an illegal (RFC 6265) cookie value that Tomcat truncates/drops -> the
# transient session ticket is lost across the redirect -> OAuth /authorize returns no code, and delegated OIDC
# login fails with "OidcMissingSessionStateException: State cannot be determined".
# This CAS dogu runs as a single pod, so cross-instance replication is unnecessary; the in-pod HTTP session
# survives all redirects (including the round-trip to the external IdP). If CAS is ever scaled beyond one pod,
# enable sticky sessions at the ingress or re-enable replication with a properly encrypted session cookie.
# Two independent subsystems, two independent settings -> both must be disabled. Also these are deprecated with no alternative.
cas.authn.oauth.session-replication.replicate-sessions=false
cas.authn.pac4j.core.session-replication.replicate-sessions=false
########################################################################################################################

########################################################################################################################
# JSON Registry
# Configuration guide: https://apereo.github.io/cas/7.0.x/services/JSON-Service-Management.html
# ----------------------------------------------------------------------------------------------------------------------
cas.service-registry.json.location={{if eq (.GlobalConfig.GetOrDefault "stage" "production") "production"}}file:/etc/cas/services/production{{else}}file:/etc/cas/services/development{{end}}
cas.service-registry.json.watcher-enabled=true
cas.service-registry.templates.directory.location=file:/etc/cas/services/templates
# Increase start-delay of scheduler to prevent startup-errors on slow starts
cas.service-registry.schedule.start-delay=PT1M
########################################################################################################################

# always enable password reset
cas.authn.pm.reset.multifactor-authentication-enabled=false

{{ if eq (.GlobalConfig.GetOrDefault "2fa/activate" "false") "true"}}
#### multi factor authentication ####
cas.authn.mfa.triggers.global.global-provider-id=mfa-gauth
cas.authn.mfa.core.provider-selection.provider-selection-enabled=true
cas.authn.mfa.core.provider-selection.cookie.enabled=false

cas.authn.mfa.core.provider-selection.cookie.crypto.encryption.key={{ .Config.GetAndDecrypt "2fa/encryption_key" }}
cas.authn.mfa.core.provider-selection.cookie.crypto.signing.key={{ .Config.GetAndDecrypt "2fa/signing_key" }}

### gauth ###
cas.authn.mfa.gauth.core.issuer=CASIssuer
cas.authn.mfa.gauth.json.location=file:/etc/cas/gauth/gauths.json
cas.authn.mfa.gauth.core.scratch-codes.encryption.key={{ .Config.GetAndDecrypt "2fa/scratch_codes/encryption_key" }}
cas.authn.mfa.gauth.crypto.encryption.key={{ .Config.GetAndDecrypt "2fa/encryption_key" }}
cas.authn.mfa.gauth.crypto.signing.key={{ .Config.GetAndDecrypt "2fa/signing_key" }}
cas.authn.mfa.gauth.core.label={{ .Config.Get "normalized_fqdn" }}
cas.authn.mfa.gauth.bypass.principal-attribute-name=patAuthentication
cas.authn.mfa.gauth.bypass.principal-attribute-value=true

### api ###
management.endpoints.web.exposure.include=health,gauthCredentialRepository
cas.monitor.endpoints.endpoint.gauthCredentialRepository.access=AUTHENTICATED
management.endpoint.gauthCredentialRepository.enabled=true
{{ end }}

{{ if and (.Config.Exists "2fa/api_user_name") (.Config.Exists "2fa/api_user_password") }}
{{ $apiUser := .Config.GetAndDecrypt "2fa/api_user_name" }}
{{ if ne $apiUser "" }}
spring.security.user.name={{ $apiUser }}
spring.security.user.password={{ .Config.GetAndDecrypt "2fa/api_user_password" }}
{{ end }}
{{ end }}

########################################################################################################################
# PAT service
personal-acces-token-service.enabled={{ .Config.GetOrDefault "pat/enabled" "false" }}
personal-acces-token-service.database-url={{ .Config.GetOrDefault "pat/database_url" "jdbc:sqlite:/var/ces/config/pats.db" }}
personal-acces-token-service.expiry-notification.enabled={{ .Config.GetOrDefault "pat/expiry_notification/enabled" "true" }}
personal-acces-token-service.expiry-notification.cron={{ .Config.GetOrDefault "pat/expiry_notification/cron" "0 0 8 * * *" }}
personal-acces-token-service.expiry-notification.from={{ .Config.GetOrDefault "pat/expiry_notification/from" "cas.dogu@cloudogu.com" }}
########################################################################################################################

########################################################################################################################
# URL Validation
custom.validation.allow-local-urls={{ .Config.GetOrDefault "allow_local_urls" "false"}}
########################################################################################################################

# OIDC/LDAP synchronization
oidc.ldap-sync.enabled={{ .Config.GetOrDefault "oidc/enabled" "false" }}
oidc.ldap-sync.interval={{ .Config.Get "oidc/ldap_sync/interval" }}
oidc.ldap-sync.timeout={{ .Config.Get "oidc/ldap_sync/timeout" }}
oidc.ldap-sync.scim.base-url={{ .Config.GetOrDefault "oidc/ldap_sync/scim_base_url" "" }}
oidc.ldap-sync.scim.group-ids={{ .Config.GetOrDefault "oidc/allowed_groups" "" }}
oidc.ldap-sync.scim.authentication-method={{ .Config.Get "oidc/ldap_sync/authentication_method" }}
oidc.ldap-sync.scim.token-uri={{ .Config.GetOrDefault "oidc/ldap_sync/token_uri" "" }}
oidc.ldap-sync.scim.username={{ .Config.GetOrDefault "oidc/ldap_sync/scim_username" (.Config.GetOrDefault "oidc/client_id" "") }}
{{ if eq (.Env.Get "RUNTIME_MODE") "component" }}
oidc.ldap-sync.scim.password={{ .Env.Get "OIDC_CLIENT_SECRET" }}
{{ else if .Config.Exists "oidc/ldap_sync/scim_password" -}}
oidc.ldap-sync.scim.password={{ .Config.GetAndDecrypt "oidc/ldap_sync/scim_password" }}
{{ else if .Config.Exists "oidc/client_secret" -}}
oidc.ldap-sync.scim.password={{ .Config.GetAndDecrypt "oidc/client_secret" }}
{{- else -}}
oidc.ldap-sync.scim.password=
{{- end }}
oidc.ldap-sync.scim.page-size={{ .Config.Get "oidc/ldap_sync/scim_page_size" }}
oidc.ldap-sync.mapping.scim-identity-attribute={{ .Config.Get "oidc/ldap_sync/scim_identity_attribute" }}
oidc.ldap-sync.mapping.ldap-identity-attribute={{ .Config.Get "oidc/ldap_sync/ldap_identity_attribute" }}
oidc.ldap-sync.ldap.external-attribute={{ .Config.Get "oidc/ldap_sync/ldap_external_attribute" }}
oidc.ldap-sync.ldap.external-value={{ .Config.Get "oidc/ldap_sync/ldap_external_value" }}
