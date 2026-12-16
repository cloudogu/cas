# Two-Factor Authentication

CAS supports two-factor authentication with TOTP (Time-based One-Time Password). Once activated,
all employees will need an authenticator app such as Google Authenticator or Microsoft Authenticator to log in.

## Activation

Open the `global-config` ConfigMap and set the global configuration key `2fa/activate` to `true`.

```shell
kubectl edit -n ecosystem configmap global-config
```

```yaml
data:
  config.yaml: |
    2fa:
      activate: true
```

Restart the CAS Dogu for the configuration to take effect.

## Deactivation

If you encounter problems with two-factor authentication, set `2fa/activate` to `false` in the same ConfigMap.
Disabling the feature does not regenerate the internal encryption codes.

```yaml
data:
  config.yaml: |
    2fa:
      activate: false
```

Restart the CAS Dogu for the configuration to take effect.
