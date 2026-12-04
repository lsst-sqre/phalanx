# observatorystate

Observatory State REST API service

## Source Code

* <https://github.com/lsst-ts/ts_observatorystate>

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| affinity | object | `{}` | Affinity rules for the observatorystate pod |
| autoscaling | object | `{"enabled":false,"maxReplicas":100,"minReplicas":1,"targetCPUUtilizationPercentage":80,"targetMemoryUtilizationPercentage":80}` | Observatorystate autoscaling settings |
| autoscaling.enabled | bool | false | enable observatorystate autoscaling |
| autoscaling.maxReplicas | int | `100` | maximum number of observatorystate replicas |
| autoscaling.minReplicas | int | `1` | minimum number of observatorystate replicas |
| autoscaling.targetCPUUtilizationPercentage | int | `80` | Target CPU utilization for observatorystate pod autoscale calculations |
| autoscaling.targetMemoryUtilizationPercentage | int | `80` | Target memory utilization for observatorystate pod autoscale calculations |
| config | object | `{"site_id":""}` | Application-specific configuration |
| config.site_id | string | `""` | Site ID; a non-empty string of up to 16 characters. This should be different for each non-sandbox deployment. Sandboxes should use `test`. |
| db.database | string | `"observatorystate"` | database name |
| db.host | string | `"postgres.postgres"` | database host |
| db.port | int | `5432` | database port |
| db.user | string | `"observatorystate"` | database user |
| fullnameOverride | string | `""` | Override the full name for resources (includes the release name) |
| global.host | string | Set by Argo CD | Host name for ingress |
| global.vaultSecretsPath | string | Set by Argo CD | Base path for Vault secrets |
| image.pullPolicy | string | `"Always"` | Pull policy for the observatorystate image |
| image.repository | string | `"lsstts/observatorystate"` | observatorystate image to use |
| image.tag | string | The appVersion of the chart | Tag of exposure image to use |
| ingress.auth.enabled | bool | `false` | Whether to require Gafaelfawr authentication for access |
| nameOverride | string | `""` | Override the base name for resources |
| nodeSelector | object | `{}` | Node selector rules for the observatorystate pod |
| podAnnotations | object | `{}` | Annotations for the observatorystate pod |
| podSecurityContext | object | `{}` | Security context for the observatorystate pod |
| replicaCount | int | `1` | Number of observatorystate replicas to run |
| resources | object | `{"limits":{"cpu":1,"memory":"900Mi"},"requests":{"cpu":"300m","memory":"300Mi"}}` | Resource limits and requests for the observatorystate pod |
| securityContext | object | `{}` | Security context for the observatorystate deployment |
| tolerations | list | `[]` | Tolerations for the observatorystate pod |
