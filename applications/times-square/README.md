# times-square

An API service for managing and rendering parameterized Jupyter notebooks.

## Source Code

* <https://github.com/lsst-sqre/times-square>

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| affinity | object | `{}` | Affinity rules for the times-square deployment pod |
| autoscaling.enabled | bool | `false` | Enable autoscaling of times-square deployment |
| autoscaling.maxReplicas | int | `100` | Maximum number of times-square deployment pods |
| autoscaling.minReplicas | int | `1` | Minimum number of times-square deployment pods |
| autoscaling.targetCPUUtilizationPercentage | int | `80` | Target CPU utilization of times-square deployment pods |
| cloudsql.enabled | bool | `false` | Enable the Cloud SQL Auth Proxy sidecar, used with Cloud SQL databases on Google Cloud |
| cloudsql.image.pullPolicy | string | `"IfNotPresent"` | Pull policy for Cloud SQL Auth Proxy images |
| cloudsql.image.repository | string | `"gcr.io/cloudsql-docker/gce-proxy"` | Cloud SQL Auth Proxy image to use |
| cloudsql.image.tag | string | `"1.38.7"` | Cloud SQL Auth Proxy tag to use |
| cloudsql.instanceConnectionName | string | `""` | Instance connection name for a Cloud SQL PostgreSQL instance |
| cloudsql.resources | object | See `values.yaml` | Resource requests and limits for Cloud SQL pod |
| cloudsql.serviceAccount | string | `""` | The Google service account that has an IAM binding to the `times-square` Kubernetes service accounts and has the `cloudsql.client` role |
| config.databaseUrl | string | None, must be set | URL for the PostgreSQL database |
| config.defaultExecutionTimeout | string | `"300"` | Default execution timeout for notebooks in seconds |
| config.enableGitHubApp | string | `"False"` | Toggle to enable the GitHub App functionality |
| config.githubAppId | string | `""` | GitHub application ID |
| config.githubCheckRunTimeout | string | `"3600"` | Timeout for GitHub check runs in seconds |
| config.githubOrgs | string | `"lsst,lsst-sqre,lsst-dm,lsst-ts,lsst-so,lsst-pst"` | GitHub organizations that can sync repos to Times Square (comma-separated). |
| config.htmlKeyMigration.dryRun | bool | `true` | Whether to run the HTML key migration job as a dry-run only |
| config.htmlKeyMigration.enabled | bool | `false` | Whether to run the HTML key migration job as a pre-install/upgrade hook |
| config.htmlKeyMigration.page | string | `""` | The name of the page to migrate, if set |
| config.httpClientTimeout | string | `"30"` | Timeout for the shared HTTP client used for all outbound requests (GitHub API and Noteburst) in seconds |
| config.logLevel | string | `"INFO"` | Logging level: "DEBUG", "INFO", "WARNING", "ERROR", "CRITICAL" |
| config.name | string | `"times-square"` | Name of the service. |
| config.nbstripoutMigration.dryRun | bool | `false` | Whether to run the nbstripout migration job as a dry-run only |
| config.nbstripoutMigration.enabled | bool | `false` | Whether to run the nbstripout migration job as a pre-install/upgrade hook |
| config.nbstripoutMigration.onDemand | bool | `false` | Whether to run the job on demand or as a hook (default) |
| config.profile | string | `"production"` | Run profile: "production" or "development" |
| config.redisCacheUrl | string | Points to embedded Redis | URL for Redis html / noteburst job cache database |
| config.redisQueueUrl | string | Points to embedded Redis | URL for Redis arq queue database |
| config.renameGithubOwner.dryRun | bool | `false` | Whether to run the rename-github-owner job as a dry-run only |
| config.renameGithubOwner.enabled | bool | `false` | Whether to deploy the on-demand `rename-github-owner` Job to rewrite the `github_owner` column on pages after a GitHub org/user rename. |
| config.renameGithubOwner.new | string | `"lsst-so"` | Replacement `github_owner` value (passed as `--new`). |
| config.renameGithubOwner.old | string | `"lsst-sitcom"` | Current `github_owner` value to rewrite (passed as `--old`). |
| config.sentryTracesSampleRate | float | `0` | Fraction of traces to send to Sentry, between 0 and 1 |
| config.updateSchema | bool | false to disable schema upgrades | Whether to run the database migration job |
| config.worker.enableLivenessCheck | bool | `true` | Enable liveness checks for the arq queue |
| fullnameOverride | string | `""` | Override the full name for resources (includes the release name) |
| global.baseUrl | string | Set by times-square Argo CD Application | Base URL for the environment |
| global.enviromentName | string | Set by times-square Argo CD Application | Name of enviroment |
| global.host | string | Set by times-square Argo CD Application | Host name for ingress |
| global.vaultSecretsPathPrefix | string | Set by times-square Argo CD Application | Base path for Vault secrets |
| image.pullPolicy | string | `"IfNotPresent"` | Pull policy for the times-square image |
| image.repository | string | `"ghcr.io/lsst-sqre/times-square"` | Image to use in the times-square deployment |
| image.tag | string | `""` | Overrides the image tag whose default is the chart appVersion. |
| imagePullSecrets | list | `[]` | Secret names to use for all Docker pulls |
| ingress.annotations | object | `{}` | Additional annotations for the ingress rule |
| ingress.defaultScope | string | `"exec:notebook"` | scope for general operations |
| ingress.path | string | `"/times-square/api"` | Root URL path prefix for times-square API |
| ingress.templateApiScope | string | `"exec:notebook"` | scope for using just the template engine |
| nameOverride | string | `""` | Override the base name for resources |
| nodeSelector | object | `{}` |  |
| podAnnotations | object | `{}` | Annotations for the times-square deployment pod |
| redis.affinity | object | `{}` | Affinity rules for the Redis pod |
| redis.nodeSelector | object | `{}` | Node selection rules for the Redis pod |
| redis.persistence.enabled | bool | `true` | Whether to persist Redis storage and thus tokens. Setting this to false will use `emptyDir` and reset all tokens on every restart. Only use this for a test deployment. |
| redis.persistence.size | string | `"8Gi"` | Amount of persistent storage to request |
| redis.persistence.storageClass | string | `""` | Class of storage to request |
| redis.persistence.volumeClaimName | string | `""` | Use an existing PVC, not dynamic provisioning. If this is set, the size, storageClass, and accessMode settings are ignored. |
| redis.podAnnotations | object | `{}` | Pod annotations for the Redis pod |
| redis.resources | object | See `values.yaml` | Resource limits and requests for the Redis pod |
| redis.tolerations | list | Tolerate GKE arm64 taint | Tolerations for the Redis pod |
| replicaCount.api | int | `1` | Number of API deployment pods to start |
| replicaCount.worker | int | `1` | Number of worker deployment pods to start |
| resources | object | see `values.yaml` | Resource limits and requests for the times-square deployment pod |
| service.port | int | `8080` | Port of the service to create and map to the ingress |
| service.type | string | `"ClusterIP"` | Type of service to create |
| serviceAccount.annotations | object | `{}` | Annotations to add to the service account. If Cloud SQL is in use, the annotation specifying the Google service account will also be added. |
| serviceAccount.create | bool | `false` | Force creation of a service account. Normally, no service account is used or mounted. If Cloud SQL is enabled, a service account is always created regardless of this value. |
| serviceAccount.name | string | Name based on the fullname template | Name of the service account to use |
| tolerations | list | Tolerate GKE arm64 taint | Tolerations for the times-square deployment pod |
