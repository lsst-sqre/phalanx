# rapid-analysis

A Helm chart for deploying the Rapid Analysis services.

## Source Code

* <https://github.com/lsst-so/rubintv_production>

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| global.baseUrl | string | Set by Argo CD | Base URL for the environment |
| global.host | string | Set by Argo CD | Host name for ingress |
| global.vaultSecretsPath | string | Set by Argo CD | Base path for Vault secrets |
| rapid-analysis | object | `{}` | Settings for the Rapid Analysis pods, documented in the shared chart charts/rapid-analysis |
