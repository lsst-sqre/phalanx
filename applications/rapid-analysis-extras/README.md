# rapid-analysis-extras

Optional Rapid Analysis services, deployed separately from the core processing in rapid-analysis.

## Source Code

* <https://github.com/lsst-so/rubintv_production>

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| global.baseUrl | string | Set by Argo CD | Base URL for the environment |
| global.host | string | Set by Argo CD | Host name for ingress |
| global.vaultSecretsPath | string | Set by Argo CD | Base path for Vault secrets |
| rapid-analysis.namespace | string | `"rapid-analysis-extras"` | The namespace where the pods are deployed |
