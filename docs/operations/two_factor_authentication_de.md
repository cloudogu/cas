# Zwei-Faktor-Authentifizierung

CAS unterstützt Zwei-Faktor-Authentifizierung mit TOTP (Time-based One-Time Password). Nach der Aktivierung benötigen
alle Mitarbeitenden eine Authenticator-App wie z. B. Google Authenticator oder Microsoft Authenticator, um sich anzumelden.

## Aktivierung

Öffne die ConfigMap `global-config` und setze den globalen Konfigurationsschlüssel `2fa/activate` auf `true`.

```shell
kubectl edit -n ecosystem configmap global-config
```

```yaml
data:
  config.yaml: |
    2fa:
      activate: true
```

Das CAS-Dogu muss neu gestartet werden, damit die Konfiguration wirksam wird.

## Deaktivierung

Bei Problemen mit der Zwei-Faktor-Authentifizierung kann die Funktion deaktiviert werden. Setze dazu
`2fa/activate` in derselben ConfigMap auf `false`. Durch eine Deaktivierung werden die internen Verschlüsselungscodes
nicht neu generiert.

```yaml
data:
  config.yaml: |
    2fa:
      activate: false
```

Das CAS-Dogu muss neu gestartet werden, damit die Konfiguration wirksam wird.
