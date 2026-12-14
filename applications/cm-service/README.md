# cm-service

Campaign Management for Rubin Data Release Production

## Source Code

* <https://github.com/lsst-dm/cm-service>

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| backend.affinity | object | `{}` | Affinity rules for the backend pods |
| backend.docsPath | string | `"/docs"` | URL path prefix for apidocs |
| backend.image.pullPolicy | string | `"IfNotPresent"` | Pull policy for the backend image |
| backend.image.repository | string | `"ghcr.io/lsst-dm/cm-service"` | Image to use for backend containers |
| backend.image.tag | string | The appVersion of the chart | Tag of backend image to use |
| backend.nodeSelector | object | `{}` | Node selector rules for the backend pods |
| backend.podAnnotations | object | `{}` | Annotations for the backend pods |
| backend.prefix | string | `"/api"` | Path prefix on which the api is availble |
| backend.replicaCount | int | `1` | Number of backend api pods to start |
| backend.resources | object | See `values.yaml` | Resource limits and requests for the backend pods |
| backend.tolerations | list | `[]` | Tolerations for the backend pods |
| config.aws.credentialsFileSecretKey | string | `"aws-credentials-file"` | Key within the AWS secret with the contents of an AWS credentials file |
| config.aws.defaultAccessKeyIdSecretKey | string | `"aws-access-key-id"` | Key within the AWS secret with the ACCESS_KEY_ID for the default profile |
| config.aws.defaultS3EndpointUrl | string | `nil` | URL to use as an S3 (Object Store) Endpoint |
| config.aws.defaultSecretAccessKeySecretKey | string | `"aws-secret-access-key"` | Key within the AWS secret with the SECRET_ACCESS_KEY for the default profile |
| config.aws.profiles | object | `{}` | Named profiles to include in service's AWS config file |
| config.aws.secretName | string | `"cm-service"` | Name of a secret with AWS authn details |
| config.butler.authentication_file | string | `nil` | The path to a butler database authentication file (e.g., db-auth.yaml) |
| config.butler.dbAuth.secretKey | string | `""` | The keyname within the secret data dictionary with the dbAuth payload |
| config.butler.dbAuth.secretName | string | `""` | The name of a secret with Butler a dbAuth payload |
| config.butler.mountPath | string | `nil` | If specified, path within bound PV used for butler remote area |
| config.butler.repositories | object | `{}` | A mapping of butler repository names to their URIs that will be known to the service. |
| config.butler.repository_index | string | `nil` | The path to a butler repository index file (e.g., data_repos.yaml) |
| config.butler.storage | string | `"1Gi"` | Minimum storage requested in the butler remote area PVC |
| config.butler.storageClassName | string | `nil` | If specified, name of storage class requested in butler remote area PVC |
| config.butler.subPath | string | `nil` | If specified, sub-path within bound PV to be mounted as butler remote area |
| config.db.echo | bool | `false` | Whether to echo SQLAlchemy generated SQL to the log |
| config.db.hostname | string | `""` | Name of the database host |
| config.db.name | string | `"cmservice"` | Name of the database to use for the application |
| config.db.port | int | `5432` | Port number of the database host |
| config.db.secretKey | string | `"postgres-password"` | Key within db authn secret with db password |
| config.db.secretName | string | `"cm-service"` | Name of a secret with db authn details |
| config.db.username | string | `"cmservice"` | Name of the database user to use for the application |
| config.features | object | `{}` | Enabled features as a mapping of feature to "1" (enabled) or "0" (disabled) |
| config.htcondor.collectorHost | string | `nil` | If specified, name of a default htcondor collector host |
| config.htcondor.fsRemoteDir.mountPath | string | `nil` | If specified, path within bound PV used for condor fs-remote |
| config.htcondor.fsRemoteDir.storage | string | `"1Gi"` | Minimum storage requested in the condor fs-remote PVC |
| config.htcondor.fsRemoteDir.storageClassName | string | `nil` | If specified, name of storage class requested for condor fs-remote PVC |
| config.htcondor.fsRemoteDir.subPath | string | `nil` | If specified, sub-path within bound PV to be mounted as condor fs-remote |
| config.htcondor.idtokensDir | string | `"/etc/htcondor/tokens.d"` | The path within the service pod used for htcondor idtoken storage |
| config.htcondor.pools | list | `[]` | HTCondor pools known to the application, as a list of secret names appended to `htcondor-idtoken-` |
| config.htcondor.scheddHost | string | `nil` | If specified, name of a default htcondor schedd host |
| config.logLevel | string | `"INFO"` | Logging level (`DEBUG`, `INFO`, `WARNING`, `ERROR`, or `CRITICAL`) |
| config.logProfile | string | `"production"` | Logging profile (`production` for JSON, `development` for human-friendly) |
| config.notifications.fernetSecretKey | string | `"notifications-fernet-key"` | Key used to decrypt Notification secrets |
| config.notifications.secretName | string | `"cm-service"` | Name of Secret with Notification secrets |
| config.notifications.webhookUrlSecretKey | string | `"slack-webhook-url"` | Secret key for Default Slack webhook URL |
| config.outputVolume.mountPath | string | `nil` | If specified, full path to the output volume mount target |
| config.outputVolume.storage | string | `"1Gi"` | Minimum storage requested in service output area PVC |
| config.outputVolume.storageClassName | string | `nil` | If specified, name of storage class requested in service output area PVC |
| config.outputVolume.subPath | string | `nil` | If specified, sub-path within bound PV to be mounted at service output area |
| config.panda.behindLb | string | `"0"` | PanDA host behind load balancer |
| config.panda.idTokenSecretKey | string | `"panda-id-token"` | Secret key for PanDA id-token value |
| config.panda.monitorUrl | string | `nil` | URL of a panda monitor host |
| config.panda.refreshTokenSecretKey | string | `"panda-refresh-token"` | Secret key for PanDA refresh-token value |
| config.panda.secretName | string | `"cm-service"` | Name of Secret with PanDA secrets |
| config.panda.url | string | `nil` | URL of a panda host, used for base, tls, and cache URLs |
| config.panda.useNativeHttplib | string | `"1"` | PanDA Use Native HTTPLib instead of Curl |
| config.panda.verifyHost | string | `"1"` | PanDA host TLS verification |
| config.panda.virtualOrganization | string | `"Rubin"` | PanDA Virtual Organization Name for oidc |
| daemon.affinity | object | `{}` | Affinity rules for the daemon pods |
| daemon.image.pullPolicy | string | `"IfNotPresent"` | Pull policy for the daemon image |
| daemon.image.repository | string | `"ghcr.io/lsst-dm/cm-daemon"` | Image to use for daemon containers |
| daemon.image.tag | string | The appVersion of the chart | Tag of daemon image to use |
| daemon.nodeSelector | object | `{}` | Node selection rules for the daemon pods |
| daemon.podAnnotations | object | `{}` | Annotations for the daemon pods |
| daemon.replicaCount | int | `1` | Number of daemon pods to start |
| daemon.resources | object | See `values.yaml` | Resource limits and requests for the daemon pods |
| daemon.security.gid | int | `0` | Effective GID for daemon user |
| daemon.security.uid | int | `0` | Effective UID for daemon user |
| daemon.tolerations | list | `[]` | Tolerations for the daemon pods |
| global.host | string | Set by Argo CD | Host name for ingress |
| global.vaultSecretsPath | string | Set by Argo CD | Base path for Vault secrets |
| ingress.annotations | object | `{}` | Additional annotations for the ingress rule |
| ingress.fqdnUrl | string | `nil` | URL FQDN, used to write absolute URLs in notifications |
| ingress.prefix | string | `nil` | Path prefix used on the ingress |
| internalDB | bool | `false` | Whether to use the internal (phalanx) database |
| web.affinity | object | `{}` | Affinity rules for the web pods |
| web.grafana.campaignHistoryDashboard | string | `"d/abcdef/campaign-history"` | Campaign History Dashboard path |
| web.grafana.url | string | `"http://grafana:3000"` | Grafana base url |
| web.image.pullPolicy | string | `"IfNotPresent"` | Pull policy for the web image |
| web.image.repository | string | `"ghcr.io/lsst-dm/cm-web"` | Image to use for web containers |
| web.image.tag | string | The appVersion of the chart | Tag of web image to use |
| web.nodeSelector | object | `{}` | Node selection rules for the web pods |
| web.podAnnotations | object | `{}` | Annotations for the web pods |
| web.prefix | string | `"/gui"` | ASGI Root path for application |
| web.replicaCount | int | `1` | Number of web pods to start |
| web.resources | object | See `values.yaml` | Resource limits and requests for the web pods |
| web.security.gid | int | `65532` | Effective GID for nonroot user |
| web.security.uid | int | `65532` | Effective UID for nonroot user |
| web.tokenPath | string | `"/settings/tokens"` | Path to gafaelfawr token management |
| web.tolerations | list | `[]` | Tolerations for the web pods |
