# sasquatch

Rubin Observatory's telemetry service

**Homepage:** <https://sasquatch.lsst.io/>

## Source Code

* <https://github.com/influxdata/influxdb>
* <https://github.com/obsidiandynamics/kafdrop>
* <https://github.com/confluentinc/kafka-rest>
* <https://github.com/lsst-sqre/sasquatch>

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| global.host | string | Set by Argo CD | Host name for ingress |
| global.vaultSecretsPath | string | Set by Argo CD | Base path for Vault secrets |
| alert-brokers.enabled | bool | `false` | Whether to enable the alert-brokers subchart |
| alert-database.enabled | bool | `false` | Whether to enable the alert-database subchart |
| alert-stream-schema-sync.enabled | bool | `false` | Whether to enable the alert-stream-schema-sync subchart |
| app-metrics.apps | list | `[]` | The apps to create configuration for. |
| app-metrics.enabled | bool | `false` | Enable the app-metrics subchart with topic, user, and telegraf configurations |
| backpack.enabled | bool | `false` | Whether to enable the backpack subchart |
| backup.enabled | bool | `false` | Whether to enable the backups subchart |
| benchmark.enabled | bool | `false` |  |
| chronograf.enabled | bool | `true` | Whether to enable Chronograf |
| chronograf.env | object | See `values.yaml` | Additional environment variables for Chronograf |
| chronograf.envFromSecret | string | `"sasquatch-chronograf-oidc"` | Name of the Chronograf OIDC secret containing `GENERIC_CLIENT_ID`, `GENERIC_CLIENT_SECRET`, and `TOKEN_SECRET`. |
| chronograf.image.repository | string | `"docker.io/library/chronograf"` | Docker image to use for Chronograf |
| chronograf.image.tag | string | `"1.11.7"` | Docker tag to use for Chronograf |
| chronograf.ingress.className | string | `"nginx"` | Ingress class to use |
| chronograf.ingress.enabled | bool | `false` | Whether to enable the Chronograf ingress |
| chronograf.ingress.hostname | string | None, must be set if the ingress is enabled | Hostname of the ingress |
| chronograf.ingress.path | string | `"/chronograf"` | Path for the ingress |
| chronograf.ingress.tls | bool | `false` | Whether to obtain TLS certificates for the ingress hostname |
| chronograf.persistence.enabled | bool | `true` | Whether to enable persistence for Chronograf data |
| chronograf.persistence.size | string | `"100Gi"` | Size of data store to request, if enabled |
| chronograf.resources | object | See `values.yaml` | Kubernetes resource requests and limits for Chronograf |
| chronograf.updateStrategy.type | string | `"Recreate"` | Deployment strategy, use recreate with persistence enabled |
| consdb.enabled | bool | `false` | Whether to enable the consdb subchart |
| control-system.enabled | bool | `false` | Whether to enable the control-system subchart |
| customInfluxDBIngress.annotations | object | See `values.yaml` | Annotations to add to the ingress |
| customInfluxDBIngress.enabled | bool | `false` | Whether to enable the custom ingress for InfluxDB OSS |
| customInfluxDBIngress.hostname | string | None, must be set if the ingress is enabled | Hostname of the ingress |
| customInfluxDBIngress.path | string | `"/influxdb(/\|$)(.*)"` | Path for the ingress |
| data-transfer-monitoring.enabled | bool | `false` | Whether to enable the data-transfer-monitoring subchart |
| gafaelfawrServiceToken.enabled | bool | `false` | Whether to create a Gafaelfawr service token for Sasquatch |
| grafana.enabled | bool | `false` | Whether to enable the grafana subchart |
| influxdb-enterprise-active.enabled | bool | `false` | Whether to enable influxdb-enterprise-active |
| influxdb-enterprise-standby.enabled | bool | `false` | Whether to enable influxdb-enterprise-standby |
| influxdb-enterprise.enabled | bool | `false` | Whether to enable influxdb-enterprise |
| influxdb-migration.enabled | bool | `false` | Whether to enable the influxdb-migration subchart |
| influxdb-users.enabled | bool | `false` | Whether to enable management of additional InfluxDB users |
| influxdb.config.continuous_queries.enabled | bool | `false` | Whether continuous queries are enabled |
| influxdb.config.coordinator.log-queries-after | string | `"15s"` | Maximum duration a query can run before InfluxDB logs it as a slow query |
| influxdb.config.coordinator.max-concurrent-queries | int | `500` | Maximum number of running queries allowed on the instance (0 is unlimited) |
| influxdb.config.coordinator.query-timeout | string | `"15s"` | Maximum duration a query is allowed to run before it is killed |
| influxdb.config.coordinator.write-timeout | string | `"1h"` | Duration a write request waits before timeout is returned to the caller |
| influxdb.config.data.cache-max-memory-size | int | `0` | Maximum size a shared cache can reach before it starts rejecting writes |
| influxdb.config.data.max-series-per-database | int | `0` | Maximum number of series allowed per database before writes are dropped. Change the setting to 0 to allow an unlimited number of series per database. |
| influxdb.config.data.trace-logging-enabled | bool | `true` | Whether to enable verbose logging of additional debug information within the TSM engine and WAL |
| influxdb.config.data.wal-fsync-delay | string | `"100ms"` | Duration a write will wait before fsyncing. This is useful for slower disks or when WAL write contention is present. |
| influxdb.config.http.auth-enabled | bool | `true` | Whether authentication is required |
| influxdb.config.http.enabled | bool | `true` | Whether to enable the HTTP endpoints |
| influxdb.config.http.flux-enabled | bool | `true` | Whether to enable the Flux query endpoint |
| influxdb.config.http.max-row-limit | int | `0` | Maximum number of rows the system can return from a non-chunked query (0 is unlimited) |
| influxdb.config.logging.format | string | `"json"` | Format to use for log messages |
| influxdb.config.logging.level | string | `"debug"` | Logging level |
| influxdb.enabled | bool | `true` | Whether InfluxDB is enabled |
| influxdb.image.tag | string | `"1.12.4"` | InfluxDB image tag |
| influxdb.ingress.annotations | object | See `values.yaml` | Annotations to add to the ingress |
| influxdb.ingress.className | string | `"nginx"` | Ingress class to use |
| influxdb.ingress.enabled | bool | `false` | Whether to enable the InfluxDB ingress |
| influxdb.ingress.hostname | string | None, must be set if the ingress is enabled | Hostname of the ingress |
| influxdb.ingress.path | string | `"/influxdb(/\|$)(.*)"` | Path for the ingress |
| influxdb.ingress.tls | bool | `false` | Whether to obtain TLS certificates for the ingress hostname |
| influxdb.initScripts.enabled | bool | `false` | Whether to enable the InfluxDB custom initialization script |
| influxdb.livenessProbe.initialDelaySeconds | int | `180` | Liveness probe initial delay in seconds |
| influxdb.persistence.enabled | bool | `true` | Whether to use persistent volume claims. By default, `storageClass` is undefined, choosing the default provisioner (standard on GKE). |
| influxdb.persistence.size | string | 1TiB for teststand deployments | Persistent volume size |
| influxdb.resources | object | See `values.yaml` | Kubernetes resource requests and limits |
| influxdb.securityContext.fsGroup | int | `1500` |  |
| influxdb.securityContext.runAsGroup | int | `1500` |  |
| influxdb.securityContext.runAsNonRoot | bool | `true` |  |
| influxdb.securityContext.runAsUser | int | `1500` |  |
| influxdb.setDefaultUser.enabled | bool | `true` | Whether the default InfluxDB user is set |
| influxdb.setDefaultUser.user.existingSecret | string | `"sasquatch"` | Use `influxdb-user` and `influxdb-password` keys from this secret |
| kafbat.enabled | bool | `false` | Whether to enable the kafbat subchart |
| kafdrop-remote.enabled | bool | `false` | Whether to enable the kafdrop-remote, an instance of kafdrop for remote topics |
| kafdrop-remote.kafka.topicPrefixes | string | None, must be set if enabled | Prefixes of the remote topics kafdrop-remote has access to. |
| kafdrop-remote.kafka.user | string | `"kafdrop-remote"` | Kafka user to use for kafdrop-remote |
| kafdrop.enabled | bool | `true` | Whether to enable the kafdrop subchart |
| kafka-connect-manager.enabled | bool | `false` | Whether to enable the Kafka Connect Manager |
| kapacitor.enabled | bool | `true` | Whether to enable Kapacitor |
| kapacitor.envVars | object | See `values.yaml` | Additional environment variables to set |
| kapacitor.existingSecret | string | `"sasquatch"` | Use `influxdb-user` and `influxdb-password` keys from this secret |
| kapacitor.image.pullPolicy | string | `"IfNotPresent"` | Pull policy for Kapacitor |
| kapacitor.image.repository | string | `"docker.io/library/kapacitor"` | Docker image to use for Kapacitor |
| kapacitor.image.tag | string | `"1.8.7"` | Tag to use for Kapacitor |
| kapacitor.influxURL | string | `"http://sasquatch-influxdb.sasquatch:8086"` | InfluxDB connection URL |
| kapacitor.persistence.enabled | bool | `true` | Whether to enable Kapacitor data persistence |
| kapacitor.persistence.size | string | `"100Gi"` | Size of storage to request if enabled |
| kapacitor.resources | object | See `values.yaml` | Kubernetes resource requests and limits for Kapacitor |
| kapacitor.squadcast | object | False. If set to true, you need to create the URL as a secret | Enable Squadcast alerts |
| kapacitor.strategy.type | string | `"Recreate"` | Deployment strategy, use recreate with persistence enabled |
| obsenv.enabled | bool | `false` | Whether to enable the obsenv subchart |
| obsforge.enabled | bool | `false` | Whether to enable the obsforge subchart |
| obsloctap.enabled | bool | `false` | Whether to enable the obsloctap subchart |
| ppdbtap.enabled | bool | `false` | Whether to enable the ppdbtap subchart |
| prompt-processing.enabled | bool | `false` | Whether to enable the prompt-processing subchart |
| redis.affinity | object | `{}` | Affinity rules for the ephemeral Redis pod |
| redis.enabled | bool | `false` | Whether to enable the ephemeral Redis instance for Trickster |
| redis.nodeSelector | object | `{}` | Node selection rules for the ephemeral Redis pod |
| redis.persistence.enabled | bool | `false` | Whether to persist Redis storage of ephemeral data. This should be false to use emptyDir for better performance. |
| redis.podAnnotations | object | `{}` | Pod annotations for the ephemeral Redis pod |
| redis.resources | object | See `values.yaml` | Resource limits and requests for the ephemeral Redis pod |
| rest-proxy.enabled | bool | `false` | Whether to enable the REST proxy |
| schema-registry-remote.enabled | bool | `false` | Whether to enable schema-registry-remote, an instance of the schema-registry for remote topics |
| schema-registry.enabled | bool | `false` | Whether to enable the schema-registry subchart |
| scimma.enabled | bool | `false` | Whether to enable the scimma subchart |
| squareEvents.enabled | bool | `false` | Enable the Square Events subchart with topic and user configurations |
| strimzi-kafka | object | `{}` |  |
| tap.enabled | bool | `false` | Whether to enable the tap subchart |
| telegraf-standby.enabled | bool | `false` | Whether to enable the telegraf-standby subchart |
| telegraf.enabled | bool | `false` | Whether to enable the telegraf subchart |
| trickster.config.backends.default.cache_name | string | `"default"` | Name of the cache to use with this backend |
| trickster.config.backends.default.negative_cache_name | string | `"general"` | Name of the negative cache to use with this backend |
| trickster.config.backends.default.origin_url | string | `"http://sasquatch-influxdb.sasquatch:8086"` | Base upstream URL for all proxied requests |
| trickster.config.backends.default.provider | string | `"influxdb"` | Backend type used by Trickster (see docs for details) |
| trickster.config.backends.default.timeseries_retention_factor | int | `1024` | Maximum number of recent timestamps to cache for a given query @default 1024 |
| trickster.config.backends.default.timeseries_ttl | string | `"6h"` | Relative expiration of cached timeseries data @default is 6h |
| trickster.config.caches.default.provider | string | `"redis"` | Cache type used by Trickster (see docs for details) |
| trickster.config.caches.default.redis.endpoint | string | `"sasquatch-redis:6379"` |  |
| trickster.config.frontend.listen_port | int | `8480` | Port to listen on for Trickster's requests |
| trickster.config.logging.log_level | string | info | Log verbosity level (debug, info, warn, error) |
| trickster.config.metrics.listen_port | int | `8481` |  |
| trickster.config.negative_caches.general.400 | string | `"3s"` | Negative cache configuration (see docs for details) |
| trickster.config.negative_caches.general.404 | string | `"3s"` |  |
| trickster.config.negative_caches.general.500 | string | `"3s"` |  |
| trickster.config.negative_caches.general.502 | string | `"3s"` |  |
| trickster.enabled | bool | `false` | Whether to enable trickster |
| trickster.image.tag | string | the chart appVersion | Trickster Docker image tag |
| trickster.persistentVolume.enabled | bool | `false` | Whether to enable persistence for Trickster cache data. This is not needed when using Redis as a backend. |
| trickster.podLabels.sasquatch-redis-client | string | `"true"` | Label to identify that Trickster is using the Sasquatch Redis instance |
| trickster.replicaCount | int | `3` | Number of Trickster replicas |
| trickster.resources.limits | object | `{"cpu":"200m","memory":"512Mi"}` | Kubernetes resource limits for Trickster |
| trickster.resources.requests | object | `{"cpu":"100m","memory":"256Mi"}` | Kubernetes resource requests and limits for Trickster |
| alert-brokers.cluster.name | string | `"sasquatch"` | Name of the Strimzi cluster. Synchronize this with the cluster name in the parent Prompt Kafka chart. |
| alert-database.fullnameOverride | string | `""` | Override the full name for resources (includes the release name) |
| alert-database.ingester.autoscaling.activationLagThreshold | string | `"10"` | Minimum lag per partition required to activate scaling from zero. Only relevant when minReplicaCount is 0. |
| alert-database.ingester.autoscaling.consumerGroup | string | `"alertdb-ingester"` | Kafka consumer group to monitor for lag. Must match the consumer group used by the ingester application. |
| alert-database.ingester.autoscaling.cooldownPeriod | int | `300` | Period to wait after the last trigger fires before scaling down (seconds). |
| alert-database.ingester.autoscaling.enabled | bool | `true` | Enable KEDA-based autoscaling for the ingester. When enabled, KEDA manages the replica count based on Kafka consumer group lag. |
| alert-database.ingester.autoscaling.lagThreshold | string | `"100"` | Target lag (messages) per partition that triggers scaling. |
| alert-database.ingester.autoscaling.maxReplicaCount | int | `10` | Maximum number of replicas the ingester can scale to. |
| alert-database.ingester.autoscaling.minReplicaCount | int | `3` | Minimum number of replicas. Set to 0 to allow scale-to-zero. |
| alert-database.ingester.autoscaling.offsetResetPolicy | string | `"latest"` | Kafka offset reset policy for the KEDA scaler if the consumer group has no committed offset. |
| alert-database.ingester.autoscaling.pollingInterval | int | `30` | How often KEDA checks Kafka consumer group lag (seconds). |
| alert-database.ingester.image.pullPolicy | string | `"IfNotPresent"` |  |
| alert-database.ingester.image.repository | string | `"lsstdm/alert_database_ingester"` |  |
| alert-database.ingester.image.tag | string | `""` |  |
| alert-database.ingester.kafka.cluster | string | `"sasquatch"` | Name of a Strimzi Kafka cluster to connect to. |
| alert-database.ingester.kafka.port | int | `9093` | Port to connect to on the Strimzi Kafka cluster. It should be an internal listener that expects TLS auth. |
| alert-database.ingester.kafka.topic | list | `["alerts-simulated"]` | Name of the topic which will holds alert data. |
| alert-database.ingester.kafka.user | string | `"alert-database-ingester"` | The username of the Kafka user identity used to connect to the broker. |
| alert-database.ingester.logLevel | string | `"verbose"` | set the log level of the application. can be 'info', or 'debug', or anything else to suppress logging. |
| alert-database.ingester.replicas | int | `1` | Number of static replicas when autoscaling is disabled. |
| alert-database.ingester.s3.alertBucket | string | `"rubin-alert-archive"` |  |
| alert-database.ingester.s3.endpointURL | string | `"https://sdfdatas3.slac.stanford.edu/"` |  |
| alert-database.ingester.s3.schemaBucket | string | `"rubin-alert-archive"` |  |
| alert-database.ingester.s3.serviceAccountName | string | `""` | Name of a service account which has credentials granting access to the alert database's backing storage buckets. |
| alert-database.ingester.s3.usdf | bool | `true` |  |
| alert-database.ingester.schemaRegistryUrl | string | `"http://sasquatch-schema-registry.sasquatch:8081"` | URL of a schema registry instance |
| alert-database.ingester.serviceAccountName | string | `"alert-database-ingester"` | The name of the Kubernetes ServiceAccount (*not* the Google Cloud IAM service account!) which is used by the alert database ingester. |
| alert-database.ingester.terminationGracePeriodSeconds | int | `60` | Seconds Kubernetes waits after SIGTERM before sending SIGKILL. Should be long enough for the ingester to finish processing its current batch, commit offsets, and leave the Kafka consumer group cleanly. |
| alert-database.ingress.annotations."nginx.ingress.kubernetes.io/rewrite-target" | string | `"/$2"` |  |
| alert-database.ingress.enabled | bool | `false` | Whether to create an ingress |
| alert-database.ingress.host | string | None, must be set if the ingress is enabled | Hostname for the ingress |
| alert-database.ingress.path | string | `"/v1"` | Subpath to host the alert database application under the ingress |
| alert-database.ingress.tls | list | `[]` | Configures TLS for the ingress if needed. If multiple ingresses share the same hostname, only one of them needs a TLS configuration. |
| alert-database.nameOverride | string | `""` | Override the base name for resources |
| alert-database.server.image.imagePullPolicy | string | `"Always"` |  |
| alert-database.server.image.repository | string | `"lsstdm/alert_database_server"` |  |
| alert-database.server.image.tag | string | `"v4.0.0"` |  |
| alert-database.server.logLevel | string | `"verbose"` | set the log level of the application. can be 'info', or 'debug', or anything else to suppress logging. |
| alert-database.server.s3.alertBucket | string | `"rubin-alert-archive"` |  |
| alert-database.server.s3.endpointURL | string | `"https://sdfdatas3.slac.stanford.edu/ "` | Project ID which has the above GCP IAM service account |
| alert-database.server.s3.schemaBucket | string | `"rubin-alert-archive"` |  |
| alert-database.server.s3.serviceAccountName | string | `""` | Name of a service account which has credentials granting access to the alert database's backing storage buckets. |
| alert-database.server.service.port | int | `3000` |  |
| alert-database.server.service.type | string | `"ClusterIP"` |  |
| alert-database.server.serviceAccountName | string | `"alertdb-reader"` | The name of the Kubernetes ServiceAccount (*not* the Google Cloud IAM service account!) which is used by the alert database server. |
| alert-database.storage.s3.alertBucket | string | `"rubin-alert-archive"` | Name of a s3 storage bucket with alert data |
| alert-database.storage.s3.endpointURL | string | `"https://sdfdatas3.slac.stanford.edu/"` |  |
| alert-database.storage.s3.schemaBucket | string | `"rubin-alert-archive"` | Name of a s3 storage bucket with schema data |
| alert-stream-schema-sync.schemaRegistryUrl | string | `"http://sasquatch-schema-registry:8081"` | URL for Schema Registry |
| alert-stream-schema-sync.schemaSync | object | `{"image":{"pullPolicy":"IfNotPresent","repository":"lsstdm/lsst_alert_packet","tag":""},"subject":"alert-packet"}` | Configuration for the Job which injects the most recent alert_packet schema into the Schema Registry |
| alert-stream-schema-sync.schemaSync.image.repository | string | `"lsstdm/lsst_alert_packet"` | Repository of a container which has the alert_packet syncLatestSchemaToRegistry.py program. |
| alert-stream-schema-sync.schemaSync.image.tag | string | `""` | Version of the container to use. If container isn't updating in Argo, switch to digest. |
| alert-stream-schema-sync.schemaSync.subject | string | `"alert-packet"` | Subject name to use when inserting data into the Schema Registry |
| app-metrics.affinity | object | `{}` | Affinity for pod assignment |
| app-metrics.apps | list | `[]` | A list of applications that will publish metrics events, and the keys that should be ingested into InfluxDB as tags.  The names should be the same as the app names in Phalanx. |
| app-metrics.args | list | `[]` | Arguments passed to the Telegraf agent containers |
| app-metrics.cluster.name | string | `"sasquatch"` | Name of the Strimzi cluster. Synchronize this with the cluster name in the parent Sasquatch chart. |
| app-metrics.debug | bool | false | Run Telegraf in debug mode. |
| app-metrics.env | list | See `values.yaml` | Telegraf agent enviroment variables |
| app-metrics.envFromSecret | string | `""` | Name of the secret with values to be added to the environment |
| app-metrics.globalAppConfig | object | See `values.yaml` | app-metrics configuration in any environment in which the subchart is enabled. This should stay globally specified here, and it shouldn't be overridden.  See [here](https://sasquatch.lsst.io/user-guide/app-metrics.html#configuration) for the structure of this value. |
| app-metrics.globalInfluxTags | list | `["application"]` | Keys in an every event sent by any app that should be recorded in InfluxDB as "tags" (vs. "fields"). These will be concatenated with the `influxTags` from `globalAppConfig` |
| app-metrics.image.pullPolicy | string | `"IfNotPresent"` | Image pull policy |
| app-metrics.image.repo | string | `"docker.io/library/telegraf"` | Telegraf image repository |
| app-metrics.image.tag | string | The appVersion of the chart | Telegraf image tag |
| app-metrics.imagePullSecrets | list | `[]` | Secret names to use for Docker pulls |
| app-metrics.influxdb.url | string | `"http://sasquatch-influxdb.sasquatch:8086"` | URL of the InfluxDB v1 instance to write to |
| app-metrics.kafkaVersion | string | `"4.1.0"` |  |
| app-metrics.nodeSelector | object | `{}` | Node labels for pod assignment |
| app-metrics.podAnnotations | object | `{}` | Annotations for the Telegraf pods |
| app-metrics.podLabels | object | `{}` | Labels for the Telegraf pods |
| app-metrics.replicaCount | int | `3` | Number of Telegraf replicas. Multiple replicas increase availability. |
| app-metrics.resources | object | See `values.yaml` | Kubernetes resources requests and limits |
| app-metrics.tolerations | list | `[]` | Tolerations for pod assignment |
| backpack.cluster.name | string | `"sasquatch"` | Name of the Strimzi cluster. Synchronize this with the cluster name in the parent Sasquatch chart. |
| backup.affinity | object | `{}` | Affinity rules for the backups deployment pod |
| backup.backupItems | list | `[{"enabled":false,"name":"chronograf","retentionDays":7},{"enabled":false,"name":"kapacitor","retentionDays":7},{"bind":"sasquatch-influxdb-enterprise-active-meta","enabled":false,"name":"influxdb-enterprise-incremental"},{"enabled":false,"name":"influxdb-oss-full","retentionDays":3}]` | List of items to backup using the sasquatch backup script |
| backup.image.pullPolicy | string | `"IfNotPresent"` | Pull policy for the backups image |
| backup.image.repository | string | `"ghcr.io/lsst-sqre/sasquatch"` | Image to use in the backups deployment |
| backup.image.tag | string | The appVersion of the chart | Tag of image to use |
| backup.k8up.enabled | bool | `false` | Whether to enable k8up backup of the backup PVC This option can be enabled at the base and summit environments only |
| backup.nodeSelector | object | `{}` | Node selection rules for the backups deployment pod |
| backup.persistence.size | string | "100Gi" | Size of the data store to request, if enabled |
| backup.persistence.storageClass | string | "" (empty string) to use the cluster default storage class | Storage class to use for the backups |
| backup.podAnnotations | object | `{}` | Annotations for the backups deployment pod |
| backup.resources | object | `{}` | Resource limits and requests for the backups deployment pod |
| backup.restore.enabled | bool | `false` | Whether to enable the restore deployment |
| backup.schedule | string | "0 3 * * *" | Schedule for executing the sasquatch backup script |
| backup.tolerations | list | `[]` | Tolerations for the backups deployment pod |
| benchmark.cluster.name | string | `"sasquatch"` | Name of the Strimzi cluster. Synchronize this with the cluster name in the parent Sasquatch chart. |
| consdb.cluster.name | string | `"sasquatch"` | Name of the Strimzi cluster. Synchronize this with the cluster name in the parent Sasquatch chart. |
| control-system.cluster.name | string | `"sasquatch"` | Name of the Strimzi cluster. Synchronize this with the cluster name in the parent Sasquatch chart. |
| control-system.topics | list | `[]` | Create lsst.s3.* related topics for the ts-salkafka user. |
| data-transfer-monitoring.cluster.name | string | `"sasquatch"` | Name of the Strimzi cluster. Synchronize this with the cluster name in the parent Sasquatch chart. |
| grafana.influxdb.databases | list | `[]` | Databases in InfluxDB exposed to Grafana. |
| grafana.influxdb.url | string | `"http://sasquatch-influxdb.sasquatch:8086"` | URL for the InfluxDB instance used by Grafana. |
| influxdb-enterprise.bootstrap.auth.secretName | string | `"sasquatch"` | Enable authentication of the data nodes using this secret, by creating a username and password for an admin account. The secret must contain keys `influxdb-user` and `influxdb-password`. |
| influxdb-enterprise.bootstrap.ddldml.configMap | string | Do not run DDL or DML | A config map containing DDL and DML that define databases, retention policies, and inject some data.  The keys `ddl` and `dml` must exist, even if one of them is empty.  DDL is executed before DML to ensure databases and retention policies exist. |
| influxdb-enterprise.bootstrap.ddldml.resources | object | `{}` | Kubernetes resources and limits for the bootstrap job |
| influxdb-enterprise.data.affinity | object | See `values.yaml` | Affinity rules for data pods |
| influxdb-enterprise.data.config.antiEntropy.enabled | bool | `false` | Enable the anti-entropy service, which copies and repairs shards |
| influxdb-enterprise.data.config.cluster.log-queries-after | string | `"10s"` | Maximum duration a query can run before InfluxDB logs it as a slow query |
| influxdb-enterprise.data.config.cluster.log-timedout-queries | bool | `true` | Whether to log timed out queries |
| influxdb-enterprise.data.config.cluster.max-concurrent-queries | int | `50` | Maximum number of running queries allowed |
| influxdb-enterprise.data.config.cluster.max-select-buckets | int | `20000` | Maximum number of GROUP BY time() buckets a single select query can retrieve |
| influxdb-enterprise.data.config.cluster.max-select-point | int | `50000000` | Maximum number of points a single select query can process before it is killed |
| influxdb-enterprise.data.config.cluster.max-select-series | int | `200000` | Maximum number of series a single select query can process before it is killed |
| influxdb-enterprise.data.config.cluster.query-timeout | string | `"180s"` | Maximum duration a query is allowed to run before it is killed |
| influxdb-enterprise.data.config.cluster.termination-query-log | bool | `true` | Whether to log queries that are terminated due to resource limits |
| influxdb-enterprise.data.config.continuousQueries.enabled | bool | `false` | Whether continuous queries are enabled |
| influxdb-enterprise.data.config.data.cache-max-memory-size | int | `0` | Maximum size a shared cache can reach before it starts rejecting writes |
| influxdb-enterprise.data.config.data.max-series-per-database | int | `10000000` | The maximum number of series allowed per database before writes are dropped when in-memory indexing is enabled. This is a safety mechanism to prevent OOM crashes when a large number of series are being written to the database. |
| influxdb-enterprise.data.config.data.trace-logging-enabled | bool | `true` | Whether to enable verbose logging of additional debug information within the TSM engine and WAL |
| influxdb-enterprise.data.config.data.wal-fsync-delay | string | `"100ms"` | Duration a write will wait before fsyncing. This is useful for slower disks or when WAL write contention is present. |
| influxdb-enterprise.data.config.hintedHandoff.max-size | int | `107374182400` | Maximum size of the hinted-handoff queue in bytes |
| influxdb-enterprise.data.config.http.auth-enabled | bool | `true` | Whether authentication is required |
| influxdb-enterprise.data.config.http.flux-enabled | bool | `true` | Whether to enable the Flux query endpoint |
| influxdb-enterprise.data.config.logging.format | string | `"json"` | Format to use for log messages |
| influxdb-enterprise.data.config.logging.level | string | `"info"` | Logging level |
| influxdb-enterprise.data.env | object | `{}` | Additional environment variables to set in the meta container |
| influxdb-enterprise.data.ingress.annotations | object | See `values.yaml` | Extra annotations to add to the data ingress |
| influxdb-enterprise.data.ingress.className | string | `"nginx"` | Ingress class name of the data service |
| influxdb-enterprise.data.ingress.enabled | bool | `false` | Whether to enable an ingress for the data service |
| influxdb-enterprise.data.ingress.hostname | string | None, must be set if the ingress is enabled | Hostname of the data ingress |
| influxdb-enterprise.data.ingress.path | string | `"/influxdb-enterprise-data(/\|$)(.*)"` | Path of the data service |
| influxdb-enterprise.data.nodeSelector | object | `{}` | Node selection rules for data pods |
| influxdb-enterprise.data.persistence.accessMode | string | `"ReadWriteOnce"` | Access mode for the persistent volume claim |
| influxdb-enterprise.data.persistence.annotations | object | `{}` | Annotations to add to the persistent volume claim |
| influxdb-enterprise.data.persistence.enabled | bool | `false` | Whether to persist data to a persistent volume |
| influxdb-enterprise.data.persistence.existingClaim | string | Use a volume claim template | Manually managed PersistentVolumeClaim to use. If defined, this PVC must be created manually before the meta service will start |
| influxdb-enterprise.data.persistence.size | string | `"8Gi"` | Size of persistent volume to request |
| influxdb-enterprise.data.persistence.storageClass | string | `""` | Storage class of the persistent volume (set to `-` to disable dynamic provisioning, leave unset to use the default provisioner |
| influxdb-enterprise.data.podAnnotations | object | `{}` | Annotations for data pods |
| influxdb-enterprise.data.podDisruptionBudget.minAvailable | int | `1` | Minimum available pods to maintain |
| influxdb-enterprise.data.podSecurityContext | object | `{}` | Pod security context for data pods |
| influxdb-enterprise.data.preruncmds | list | `[]` | Commands to run in data pods before InfluxDB is started. Each list entry should have a _cmd_ key with the command to run and an optional _description_ key describing that command |
| influxdb-enterprise.data.replicas | int | `1` | Number of data replicas to run |
| influxdb-enterprise.data.resources | object | `{"limits":{"cpu":2,"memory":"8Gi"},"requests":{"cpu":1,"memory":"4Gi"}}` | Kubernetes resources and limits for the meta container |
| influxdb-enterprise.data.securityContext | object | `{}` | Security context for meta pods |
| influxdb-enterprise.data.service.annotations | object | `{}` | Extra annotations for the data service |
| influxdb-enterprise.data.service.externalIPs | list | Do not allocate external IPs | External IPs for the data service |
| influxdb-enterprise.data.service.externalTrafficPolicy | string | Do not set an external traffic policy | External traffic policy for the data service |
| influxdb-enterprise.data.service.loadBalancerIP | string | Do not allocate a load balancer IP | Load balancer IP for the data service |
| influxdb-enterprise.data.service.nodePort | int | Do not allocate a node port | Node port for the data service |
| influxdb-enterprise.data.service.type | string | `"ClusterIP"` | Service type for the data service |
| influxdb-enterprise.data.startupProbe.enabled | bool | `false` | Whether to enable a startup probe to check if the data node is ready |
| influxdb-enterprise.data.startupProbe.failureThreshold | int | `6` | Number of failures before the pod is restarted |
| influxdb-enterprise.data.startupProbe.initialDelaySeconds | int | `60` | Number of seconds after the container has started before liveness/startup probes are initiated |
| influxdb-enterprise.data.startupProbe.periodSeconds | int | `60` | How often (in seconds) to perform the probe |
| influxdb-enterprise.data.tolerations | list | `[]` | Tolerations for data pods |
| influxdb-enterprise.envFromSecret | string | No secret | The name of a secret in the same kubernetes namespace which contain values to be added to the environment |
| influxdb-enterprise.fullnameOverride | string | `""` | Override the full name for resources (includes the release name) |
| influxdb-enterprise.image.pullPolicy | string | `"IfNotPresent"` | Pull policy for images |
| influxdb-enterprise.image.repository | string | `"influxdb"` | Docker repository for InfluxDB Enterprise images |
| influxdb-enterprise.image.tag | string | `appVersion` from `Chart.yaml` | Tagged version of the Docker image that you want to run |
| influxdb-enterprise.imagePullSecrets | list | `[]` | List of pull secrets needed for images. If set, each object in the list should have one attribute, _name_, identifying the pull secret to use |
| influxdb-enterprise.license.key | string | `""` | License key. You can put your license key here for testing this chart out, but we STRONGLY recommend using a license file stored in a secret when you ship to production. |
| influxdb-enterprise.license.secret.key | string | `"json"` | Key within that secret that contains the license |
| influxdb-enterprise.license.secret.name | string | `"influxdb-enterprise-license"` | Name of the secret containing the license |
| influxdb-enterprise.meta.affinity | object | See `values.yaml` | Affinity rules for meta pods |
| influxdb-enterprise.meta.env | object | `{}` | Additional environment variables to set in the meta container |
| influxdb-enterprise.meta.ingress.annotations | object | See `values.yaml` | Extra annotations to add to the meta ingress |
| influxdb-enterprise.meta.ingress.className | string | `"nginx"` | Ingress class name of the meta service |
| influxdb-enterprise.meta.ingress.enabled | bool | `false` | Whether to enable an ingress for the meta service |
| influxdb-enterprise.meta.ingress.hostname | string | None, must be set if the ingress is enabled | Hostname of the meta ingress |
| influxdb-enterprise.meta.ingress.path | string | `"/influxdb-enterprise-meta(/\|$)(.*)"` | Path of the meta service |
| influxdb-enterprise.meta.nodeSelector | object | `{}` | Node selection rules for meta pods |
| influxdb-enterprise.meta.persistence.accessMode | string | `"ReadWriteOnce"` | Access mode for the persistent volume claim |
| influxdb-enterprise.meta.persistence.annotations | object | `{}` | Annotations to add to the persistent volume claim |
| influxdb-enterprise.meta.persistence.enabled | bool | `false` | Whether to persist data to a persistent volume |
| influxdb-enterprise.meta.persistence.existingClaim | string | Use a volume claim template | Manually managed PersistentVolumeClaim to use. If defined, this PVC must be created manually before the meta service will start |
| influxdb-enterprise.meta.persistence.size | string | `"8Gi"` | Size of persistent volume to request |
| influxdb-enterprise.meta.persistence.storageClass | string | `""` | Storage class of the persistent volume (set to `-` to disable dynamic provisioning, leave unset to use the default provisioner |
| influxdb-enterprise.meta.podAnnotations | object | `{}` | Annotations for meta pods |
| influxdb-enterprise.meta.podDisruptionBudget.minAvailable | int | `2` | Minimum available pods to maintain |
| influxdb-enterprise.meta.podSecurityContext | object | `{}` | Pod security context for meta pods |
| influxdb-enterprise.meta.preruncmds | list | `[]` | Commands to run in meta pods before InfluxDB is started. Each list entry should have a _cmd_ key with the command to run and an optional _description_ key describing that command |
| influxdb-enterprise.meta.replicas | int | `3` | Number of meta pods to run |
| influxdb-enterprise.meta.resources | object | `{"limits":{"cpu":1,"memory":"1Gi"},"requests":{"cpu":"100m","memory":"128Mi"}}` | Kubernetes resources and limits for the meta container |
| influxdb-enterprise.meta.securityContext | object | `{}` | Security context for meta pods |
| influxdb-enterprise.meta.service.annotations | object | `{}` | Extra annotations for the meta service |
| influxdb-enterprise.meta.service.externalIPs | list | Do not allocate external IPs | External IPs for the meta service |
| influxdb-enterprise.meta.service.externalTrafficPolicy | string | Do not set an external traffic policy | External traffic policy for the meta service |
| influxdb-enterprise.meta.service.loadBalancerIP | string | Do not allocate a load balancer IP | Load balancer IP for the meta service |
| influxdb-enterprise.meta.service.nodePort | int | Do not allocate a node port | Node port for the meta service |
| influxdb-enterprise.meta.service.type | string | `"ClusterIP"` | Service type for the meta service |
| influxdb-enterprise.meta.sharedSecret.secret | object | `{"key":"secret","name":"influxdb-enterprise-shared-secret"}` | Shared secret used by the internal API for JWT authentication between InfluxDB nodes. Must have a key named `secret` that should be a long, random string See [documentation for shared-internal-secret](https://docs.influxdata.com/enterprise_influxdb/v1/administration/configure/config-data-nodes/#meta-internal-shared-secret). |
| influxdb-enterprise.meta.sharedSecret.secret.key | string | `"secret"` | Key within that secret that contains the shared secret |
| influxdb-enterprise.meta.sharedSecret.secret.name | string | `"influxdb-enterprise-shared-secret"` | Name of the secret containing the shared secret |
| influxdb-enterprise.meta.tolerations | list | `[]` | Tolerations for meta pods |
| influxdb-enterprise.nameOverride | string | `""` | Override the base name for resources |
| influxdb-enterprise.serviceAccount.annotations | object | `{}` | Annotations to add to the service account |
| influxdb-enterprise.serviceAccount.create | bool | `false` | Whether to create a Kubernetes service account to run as |
| influxdb-enterprise.serviceAccount.name | string | Name based on the chart fullname | Name of the Kubernetes service account to run as |
| influxdb-enterprise-active.bootstrap.auth.secretName | string | `"sasquatch"` | Enable authentication of the data nodes using this secret, by creating a username and password for an admin account. The secret must contain keys `influxdb-user` and `influxdb-password`. |
| influxdb-enterprise-active.bootstrap.ddldml.configMap | string | Do not run DDL or DML | A config map containing DDL and DML that define databases, retention policies, and inject some data.  The keys `ddl` and `dml` must exist, even if one of them is empty.  DDL is executed before DML to ensure databases and retention policies exist. |
| influxdb-enterprise-active.bootstrap.ddldml.resources | object | `{}` | Kubernetes resources and limits for the bootstrap job |
| influxdb-enterprise-active.data.affinity | object | See `values.yaml` | Affinity rules for data pods |
| influxdb-enterprise-active.data.config.antiEntropy.enabled | bool | `false` | Enable the anti-entropy service, which copies and repairs shards |
| influxdb-enterprise-active.data.config.cluster.log-queries-after | string | `"10s"` | Maximum duration a query can run before InfluxDB logs it as a slow query |
| influxdb-enterprise-active.data.config.cluster.log-timedout-queries | bool | `true` | Whether to log timed out queries |
| influxdb-enterprise-active.data.config.cluster.max-concurrent-queries | int | `50` | Maximum number of running queries allowed |
| influxdb-enterprise-active.data.config.cluster.max-select-buckets | int | `20000` | Maximum number of GROUP BY time() buckets a single select query can retrieve |
| influxdb-enterprise-active.data.config.cluster.max-select-point | int | `50000000` | Maximum number of points a single select query can process before it is killed |
| influxdb-enterprise-active.data.config.cluster.max-select-series | int | `200000` | Maximum number of series a single select query can process before it is killed |
| influxdb-enterprise-active.data.config.cluster.query-timeout | string | `"180s"` | Maximum duration a query is allowed to run before it is killed |
| influxdb-enterprise-active.data.config.cluster.termination-query-log | bool | `true` | Whether to log queries that are terminated due to resource limits |
| influxdb-enterprise-active.data.config.continuousQueries.enabled | bool | `false` | Whether continuous queries are enabled |
| influxdb-enterprise-active.data.config.data.cache-max-memory-size | int | `0` | Maximum size a shared cache can reach before it starts rejecting writes |
| influxdb-enterprise-active.data.config.data.max-series-per-database | int | `10000000` | The maximum number of series allowed per database before writes are dropped when in-memory indexing is enabled. This is a safety mechanism to prevent OOM crashes when a large number of series are being written to the database. |
| influxdb-enterprise-active.data.config.data.trace-logging-enabled | bool | `true` | Whether to enable verbose logging of additional debug information within the TSM engine and WAL |
| influxdb-enterprise-active.data.config.data.wal-fsync-delay | string | `"100ms"` | Duration a write will wait before fsyncing. This is useful for slower disks or when WAL write contention is present. |
| influxdb-enterprise-active.data.config.hintedHandoff.max-size | int | `107374182400` | Maximum size of the hinted-handoff queue in bytes |
| influxdb-enterprise-active.data.config.http.auth-enabled | bool | `true` | Whether authentication is required |
| influxdb-enterprise-active.data.config.http.flux-enabled | bool | `true` | Whether to enable the Flux query endpoint |
| influxdb-enterprise-active.data.config.logging.format | string | `"json"` | Format to use for log messages |
| influxdb-enterprise-active.data.config.logging.level | string | `"info"` | Logging level |
| influxdb-enterprise-active.data.env | object | `{}` | Additional environment variables to set in the meta container |
| influxdb-enterprise-active.data.ingress.annotations | object | See `values.yaml` | Extra annotations to add to the data ingress |
| influxdb-enterprise-active.data.ingress.className | string | `"nginx"` | Ingress class name of the data service |
| influxdb-enterprise-active.data.ingress.enabled | bool | `false` | Whether to enable an ingress for the data service |
| influxdb-enterprise-active.data.ingress.hostname | string | None, must be set if the ingress is enabled | Hostname of the data ingress |
| influxdb-enterprise-active.data.ingress.path | string | `"/influxdb-enterprise-data(/\|$)(.*)"` | Path of the data service |
| influxdb-enterprise-active.data.nodeSelector | object | `{}` | Node selection rules for data pods |
| influxdb-enterprise-active.data.persistence.accessMode | string | `"ReadWriteOnce"` | Access mode for the persistent volume claim |
| influxdb-enterprise-active.data.persistence.annotations | object | `{}` | Annotations to add to the persistent volume claim |
| influxdb-enterprise-active.data.persistence.enabled | bool | `false` | Whether to persist data to a persistent volume |
| influxdb-enterprise-active.data.persistence.existingClaim | string | Use a volume claim template | Manually managed PersistentVolumeClaim to use. If defined, this PVC must be created manually before the meta service will start |
| influxdb-enterprise-active.data.persistence.size | string | `"8Gi"` | Size of persistent volume to request |
| influxdb-enterprise-active.data.persistence.storageClass | string | `""` | Storage class of the persistent volume (set to `-` to disable dynamic provisioning, leave unset to use the default provisioner |
| influxdb-enterprise-active.data.podAnnotations | object | `{}` | Annotations for data pods |
| influxdb-enterprise-active.data.podDisruptionBudget.minAvailable | int | `1` | Minimum available pods to maintain |
| influxdb-enterprise-active.data.podSecurityContext | object | `{}` | Pod security context for data pods |
| influxdb-enterprise-active.data.preruncmds | list | `[]` | Commands to run in data pods before InfluxDB is started. Each list entry should have a _cmd_ key with the command to run and an optional _description_ key describing that command |
| influxdb-enterprise-active.data.replicas | int | `1` | Number of data replicas to run |
| influxdb-enterprise-active.data.resources | object | `{"limits":{"cpu":2,"memory":"8Gi"},"requests":{"cpu":1,"memory":"4Gi"}}` | Kubernetes resources and limits for the meta container |
| influxdb-enterprise-active.data.securityContext | object | `{}` | Security context for meta pods |
| influxdb-enterprise-active.data.service.annotations | object | `{}` | Extra annotations for the data service |
| influxdb-enterprise-active.data.service.externalIPs | list | Do not allocate external IPs | External IPs for the data service |
| influxdb-enterprise-active.data.service.externalTrafficPolicy | string | Do not set an external traffic policy | External traffic policy for the data service |
| influxdb-enterprise-active.data.service.loadBalancerIP | string | Do not allocate a load balancer IP | Load balancer IP for the data service |
| influxdb-enterprise-active.data.service.nodePort | int | Do not allocate a node port | Node port for the data service |
| influxdb-enterprise-active.data.service.type | string | `"ClusterIP"` | Service type for the data service |
| influxdb-enterprise-active.data.startupProbe.enabled | bool | `false` | Whether to enable a startup probe to check if the data node is ready |
| influxdb-enterprise-active.data.startupProbe.failureThreshold | int | `6` | Number of failures before the pod is restarted |
| influxdb-enterprise-active.data.startupProbe.initialDelaySeconds | int | `60` | Number of seconds after the container has started before liveness/startup probes are initiated |
| influxdb-enterprise-active.data.startupProbe.periodSeconds | int | `60` | How often (in seconds) to perform the probe |
| influxdb-enterprise-active.data.tolerations | list | `[]` | Tolerations for data pods |
| influxdb-enterprise-active.envFromSecret | string | No secret | The name of a secret in the same kubernetes namespace which contain values to be added to the environment |
| influxdb-enterprise-active.fullnameOverride | string | `""` | Override the full name for resources (includes the release name) |
| influxdb-enterprise-active.image.pullPolicy | string | `"IfNotPresent"` | Pull policy for images |
| influxdb-enterprise-active.image.repository | string | `"influxdb"` | Docker repository for InfluxDB Enterprise images |
| influxdb-enterprise-active.image.tag | string | `appVersion` from `Chart.yaml` | Tagged version of the Docker image that you want to run |
| influxdb-enterprise-active.imagePullSecrets | list | `[]` | List of pull secrets needed for images. If set, each object in the list should have one attribute, _name_, identifying the pull secret to use |
| influxdb-enterprise-active.license.key | string | `""` | License key. You can put your license key here for testing this chart out, but we STRONGLY recommend using a license file stored in a secret when you ship to production. |
| influxdb-enterprise-active.license.secret.key | string | `"json"` | Key within that secret that contains the license |
| influxdb-enterprise-active.license.secret.name | string | `"influxdb-enterprise-license"` | Name of the secret containing the license |
| influxdb-enterprise-active.meta.affinity | object | See `values.yaml` | Affinity rules for meta pods |
| influxdb-enterprise-active.meta.env | object | `{}` | Additional environment variables to set in the meta container |
| influxdb-enterprise-active.meta.ingress.annotations | object | See `values.yaml` | Extra annotations to add to the meta ingress |
| influxdb-enterprise-active.meta.ingress.className | string | `"nginx"` | Ingress class name of the meta service |
| influxdb-enterprise-active.meta.ingress.enabled | bool | `false` | Whether to enable an ingress for the meta service |
| influxdb-enterprise-active.meta.ingress.hostname | string | None, must be set if the ingress is enabled | Hostname of the meta ingress |
| influxdb-enterprise-active.meta.ingress.path | string | `"/influxdb-enterprise-meta(/\|$)(.*)"` | Path of the meta service |
| influxdb-enterprise-active.meta.nodeSelector | object | `{}` | Node selection rules for meta pods |
| influxdb-enterprise-active.meta.persistence.accessMode | string | `"ReadWriteOnce"` | Access mode for the persistent volume claim |
| influxdb-enterprise-active.meta.persistence.annotations | object | `{}` | Annotations to add to the persistent volume claim |
| influxdb-enterprise-active.meta.persistence.enabled | bool | `false` | Whether to persist data to a persistent volume |
| influxdb-enterprise-active.meta.persistence.existingClaim | string | Use a volume claim template | Manually managed PersistentVolumeClaim to use. If defined, this PVC must be created manually before the meta service will start |
| influxdb-enterprise-active.meta.persistence.size | string | `"8Gi"` | Size of persistent volume to request |
| influxdb-enterprise-active.meta.persistence.storageClass | string | `""` | Storage class of the persistent volume (set to `-` to disable dynamic provisioning, leave unset to use the default provisioner |
| influxdb-enterprise-active.meta.podAnnotations | object | `{}` | Annotations for meta pods |
| influxdb-enterprise-active.meta.podDisruptionBudget.minAvailable | int | `2` | Minimum available pods to maintain |
| influxdb-enterprise-active.meta.podSecurityContext | object | `{}` | Pod security context for meta pods |
| influxdb-enterprise-active.meta.preruncmds | list | `[]` | Commands to run in meta pods before InfluxDB is started. Each list entry should have a _cmd_ key with the command to run and an optional _description_ key describing that command |
| influxdb-enterprise-active.meta.replicas | int | `3` | Number of meta pods to run |
| influxdb-enterprise-active.meta.resources | object | `{"limits":{"cpu":1,"memory":"1Gi"},"requests":{"cpu":"100m","memory":"128Mi"}}` | Kubernetes resources and limits for the meta container |
| influxdb-enterprise-active.meta.securityContext | object | `{}` | Security context for meta pods |
| influxdb-enterprise-active.meta.service.annotations | object | `{}` | Extra annotations for the meta service |
| influxdb-enterprise-active.meta.service.externalIPs | list | Do not allocate external IPs | External IPs for the meta service |
| influxdb-enterprise-active.meta.service.externalTrafficPolicy | string | Do not set an external traffic policy | External traffic policy for the meta service |
| influxdb-enterprise-active.meta.service.loadBalancerIP | string | Do not allocate a load balancer IP | Load balancer IP for the meta service |
| influxdb-enterprise-active.meta.service.nodePort | int | Do not allocate a node port | Node port for the meta service |
| influxdb-enterprise-active.meta.service.type | string | `"ClusterIP"` | Service type for the meta service |
| influxdb-enterprise-active.meta.sharedSecret.secret | object | `{"key":"secret","name":"influxdb-enterprise-shared-secret"}` | Shared secret used by the internal API for JWT authentication between InfluxDB nodes. Must have a key named `secret` that should be a long, random string See [documentation for shared-internal-secret](https://docs.influxdata.com/enterprise_influxdb/v1/administration/configure/config-data-nodes/#meta-internal-shared-secret). |
| influxdb-enterprise-active.meta.sharedSecret.secret.key | string | `"secret"` | Key within that secret that contains the shared secret |
| influxdb-enterprise-active.meta.sharedSecret.secret.name | string | `"influxdb-enterprise-shared-secret"` | Name of the secret containing the shared secret |
| influxdb-enterprise-active.meta.tolerations | list | `[]` | Tolerations for meta pods |
| influxdb-enterprise-active.nameOverride | string | `""` | Override the base name for resources |
| influxdb-enterprise-active.serviceAccount.annotations | object | `{}` | Annotations to add to the service account |
| influxdb-enterprise-active.serviceAccount.create | bool | `false` | Whether to create a Kubernetes service account to run as |
| influxdb-enterprise-active.serviceAccount.name | string | Name based on the chart fullname | Name of the Kubernetes service account to run as |
| influxdb-enterprise-standby.bootstrap.auth.secretName | string | `"sasquatch"` | Enable authentication of the data nodes using this secret, by creating a username and password for an admin account. The secret must contain keys `influxdb-user` and `influxdb-password`. |
| influxdb-enterprise-standby.bootstrap.ddldml.configMap | string | Do not run DDL or DML | A config map containing DDL and DML that define databases, retention policies, and inject some data.  The keys `ddl` and `dml` must exist, even if one of them is empty.  DDL is executed before DML to ensure databases and retention policies exist. |
| influxdb-enterprise-standby.bootstrap.ddldml.resources | object | `{}` | Kubernetes resources and limits for the bootstrap job |
| influxdb-enterprise-standby.data.affinity | object | See `values.yaml` | Affinity rules for data pods |
| influxdb-enterprise-standby.data.config.antiEntropy.enabled | bool | `false` | Enable the anti-entropy service, which copies and repairs shards |
| influxdb-enterprise-standby.data.config.cluster.log-queries-after | string | `"10s"` | Maximum duration a query can run before InfluxDB logs it as a slow query |
| influxdb-enterprise-standby.data.config.cluster.log-timedout-queries | bool | `true` | Whether to log timed out queries |
| influxdb-enterprise-standby.data.config.cluster.max-concurrent-queries | int | `50` | Maximum number of running queries allowed |
| influxdb-enterprise-standby.data.config.cluster.max-select-buckets | int | `20000` | Maximum number of GROUP BY time() buckets a single select query can retrieve |
| influxdb-enterprise-standby.data.config.cluster.max-select-point | int | `50000000` | Maximum number of points a single select query can process before it is killed |
| influxdb-enterprise-standby.data.config.cluster.max-select-series | int | `200000` | Maximum number of series a single select query can process before it is killed |
| influxdb-enterprise-standby.data.config.cluster.query-timeout | string | `"180s"` | Maximum duration a query is allowed to run before it is killed |
| influxdb-enterprise-standby.data.config.cluster.termination-query-log | bool | `true` | Whether to log queries that are terminated due to resource limits |
| influxdb-enterprise-standby.data.config.continuousQueries.enabled | bool | `false` | Whether continuous queries are enabled |
| influxdb-enterprise-standby.data.config.data.cache-max-memory-size | int | `0` | Maximum size a shared cache can reach before it starts rejecting writes |
| influxdb-enterprise-standby.data.config.data.max-series-per-database | int | `10000000` | The maximum number of series allowed per database before writes are dropped when in-memory indexing is enabled. This is a safety mechanism to prevent OOM crashes when a large number of series are being written to the database. |
| influxdb-enterprise-standby.data.config.data.trace-logging-enabled | bool | `true` | Whether to enable verbose logging of additional debug information within the TSM engine and WAL |
| influxdb-enterprise-standby.data.config.data.wal-fsync-delay | string | `"100ms"` | Duration a write will wait before fsyncing. This is useful for slower disks or when WAL write contention is present. |
| influxdb-enterprise-standby.data.config.hintedHandoff.max-size | int | `107374182400` | Maximum size of the hinted-handoff queue in bytes |
| influxdb-enterprise-standby.data.config.http.auth-enabled | bool | `true` | Whether authentication is required |
| influxdb-enterprise-standby.data.config.http.flux-enabled | bool | `true` | Whether to enable the Flux query endpoint |
| influxdb-enterprise-standby.data.config.logging.format | string | `"json"` | Format to use for log messages |
| influxdb-enterprise-standby.data.config.logging.level | string | `"info"` | Logging level |
| influxdb-enterprise-standby.data.env | object | `{}` | Additional environment variables to set in the meta container |
| influxdb-enterprise-standby.data.ingress.annotations | object | See `values.yaml` | Extra annotations to add to the data ingress |
| influxdb-enterprise-standby.data.ingress.className | string | `"nginx"` | Ingress class name of the data service |
| influxdb-enterprise-standby.data.ingress.enabled | bool | `false` | Whether to enable an ingress for the data service |
| influxdb-enterprise-standby.data.ingress.hostname | string | None, must be set if the ingress is enabled | Hostname of the data ingress |
| influxdb-enterprise-standby.data.ingress.path | string | `"/influxdb-enterprise-data(/\|$)(.*)"` | Path of the data service |
| influxdb-enterprise-standby.data.nodeSelector | object | `{}` | Node selection rules for data pods |
| influxdb-enterprise-standby.data.persistence.accessMode | string | `"ReadWriteOnce"` | Access mode for the persistent volume claim |
| influxdb-enterprise-standby.data.persistence.annotations | object | `{}` | Annotations to add to the persistent volume claim |
| influxdb-enterprise-standby.data.persistence.enabled | bool | `false` | Whether to persist data to a persistent volume |
| influxdb-enterprise-standby.data.persistence.existingClaim | string | Use a volume claim template | Manually managed PersistentVolumeClaim to use. If defined, this PVC must be created manually before the meta service will start |
| influxdb-enterprise-standby.data.persistence.size | string | `"8Gi"` | Size of persistent volume to request |
| influxdb-enterprise-standby.data.persistence.storageClass | string | `""` | Storage class of the persistent volume (set to `-` to disable dynamic provisioning, leave unset to use the default provisioner |
| influxdb-enterprise-standby.data.podAnnotations | object | `{}` | Annotations for data pods |
| influxdb-enterprise-standby.data.podDisruptionBudget.minAvailable | int | `1` | Minimum available pods to maintain |
| influxdb-enterprise-standby.data.podSecurityContext | object | `{}` | Pod security context for data pods |
| influxdb-enterprise-standby.data.preruncmds | list | `[]` | Commands to run in data pods before InfluxDB is started. Each list entry should have a _cmd_ key with the command to run and an optional _description_ key describing that command |
| influxdb-enterprise-standby.data.replicas | int | `1` | Number of data replicas to run |
| influxdb-enterprise-standby.data.resources | object | `{"limits":{"cpu":2,"memory":"8Gi"},"requests":{"cpu":1,"memory":"4Gi"}}` | Kubernetes resources and limits for the meta container |
| influxdb-enterprise-standby.data.securityContext | object | `{}` | Security context for meta pods |
| influxdb-enterprise-standby.data.service.annotations | object | `{}` | Extra annotations for the data service |
| influxdb-enterprise-standby.data.service.externalIPs | list | Do not allocate external IPs | External IPs for the data service |
| influxdb-enterprise-standby.data.service.externalTrafficPolicy | string | Do not set an external traffic policy | External traffic policy for the data service |
| influxdb-enterprise-standby.data.service.loadBalancerIP | string | Do not allocate a load balancer IP | Load balancer IP for the data service |
| influxdb-enterprise-standby.data.service.nodePort | int | Do not allocate a node port | Node port for the data service |
| influxdb-enterprise-standby.data.service.type | string | `"ClusterIP"` | Service type for the data service |
| influxdb-enterprise-standby.data.startupProbe.enabled | bool | `false` | Whether to enable a startup probe to check if the data node is ready |
| influxdb-enterprise-standby.data.startupProbe.failureThreshold | int | `6` | Number of failures before the pod is restarted |
| influxdb-enterprise-standby.data.startupProbe.initialDelaySeconds | int | `60` | Number of seconds after the container has started before liveness/startup probes are initiated |
| influxdb-enterprise-standby.data.startupProbe.periodSeconds | int | `60` | How often (in seconds) to perform the probe |
| influxdb-enterprise-standby.data.tolerations | list | `[]` | Tolerations for data pods |
| influxdb-enterprise-standby.envFromSecret | string | No secret | The name of a secret in the same kubernetes namespace which contain values to be added to the environment |
| influxdb-enterprise-standby.fullnameOverride | string | `""` | Override the full name for resources (includes the release name) |
| influxdb-enterprise-standby.image.pullPolicy | string | `"IfNotPresent"` | Pull policy for images |
| influxdb-enterprise-standby.image.repository | string | `"influxdb"` | Docker repository for InfluxDB Enterprise images |
| influxdb-enterprise-standby.image.tag | string | `appVersion` from `Chart.yaml` | Tagged version of the Docker image that you want to run |
| influxdb-enterprise-standby.imagePullSecrets | list | `[]` | List of pull secrets needed for images. If set, each object in the list should have one attribute, _name_, identifying the pull secret to use |
| influxdb-enterprise-standby.license.key | string | `""` | License key. You can put your license key here for testing this chart out, but we STRONGLY recommend using a license file stored in a secret when you ship to production. |
| influxdb-enterprise-standby.license.secret.key | string | `"json"` | Key within that secret that contains the license |
| influxdb-enterprise-standby.license.secret.name | string | `"influxdb-enterprise-license"` | Name of the secret containing the license |
| influxdb-enterprise-standby.meta.affinity | object | See `values.yaml` | Affinity rules for meta pods |
| influxdb-enterprise-standby.meta.env | object | `{}` | Additional environment variables to set in the meta container |
| influxdb-enterprise-standby.meta.ingress.annotations | object | See `values.yaml` | Extra annotations to add to the meta ingress |
| influxdb-enterprise-standby.meta.ingress.className | string | `"nginx"` | Ingress class name of the meta service |
| influxdb-enterprise-standby.meta.ingress.enabled | bool | `false` | Whether to enable an ingress for the meta service |
| influxdb-enterprise-standby.meta.ingress.hostname | string | None, must be set if the ingress is enabled | Hostname of the meta ingress |
| influxdb-enterprise-standby.meta.ingress.path | string | `"/influxdb-enterprise-meta(/\|$)(.*)"` | Path of the meta service |
| influxdb-enterprise-standby.meta.nodeSelector | object | `{}` | Node selection rules for meta pods |
| influxdb-enterprise-standby.meta.persistence.accessMode | string | `"ReadWriteOnce"` | Access mode for the persistent volume claim |
| influxdb-enterprise-standby.meta.persistence.annotations | object | `{}` | Annotations to add to the persistent volume claim |
| influxdb-enterprise-standby.meta.persistence.enabled | bool | `false` | Whether to persist data to a persistent volume |
| influxdb-enterprise-standby.meta.persistence.existingClaim | string | Use a volume claim template | Manually managed PersistentVolumeClaim to use. If defined, this PVC must be created manually before the meta service will start |
| influxdb-enterprise-standby.meta.persistence.size | string | `"8Gi"` | Size of persistent volume to request |
| influxdb-enterprise-standby.meta.persistence.storageClass | string | `""` | Storage class of the persistent volume (set to `-` to disable dynamic provisioning, leave unset to use the default provisioner |
| influxdb-enterprise-standby.meta.podAnnotations | object | `{}` | Annotations for meta pods |
| influxdb-enterprise-standby.meta.podDisruptionBudget.minAvailable | int | `2` | Minimum available pods to maintain |
| influxdb-enterprise-standby.meta.podSecurityContext | object | `{}` | Pod security context for meta pods |
| influxdb-enterprise-standby.meta.preruncmds | list | `[]` | Commands to run in meta pods before InfluxDB is started. Each list entry should have a _cmd_ key with the command to run and an optional _description_ key describing that command |
| influxdb-enterprise-standby.meta.replicas | int | `3` | Number of meta pods to run |
| influxdb-enterprise-standby.meta.resources | object | `{"limits":{"cpu":1,"memory":"1Gi"},"requests":{"cpu":"100m","memory":"128Mi"}}` | Kubernetes resources and limits for the meta container |
| influxdb-enterprise-standby.meta.securityContext | object | `{}` | Security context for meta pods |
| influxdb-enterprise-standby.meta.service.annotations | object | `{}` | Extra annotations for the meta service |
| influxdb-enterprise-standby.meta.service.externalIPs | list | Do not allocate external IPs | External IPs for the meta service |
| influxdb-enterprise-standby.meta.service.externalTrafficPolicy | string | Do not set an external traffic policy | External traffic policy for the meta service |
| influxdb-enterprise-standby.meta.service.loadBalancerIP | string | Do not allocate a load balancer IP | Load balancer IP for the meta service |
| influxdb-enterprise-standby.meta.service.nodePort | int | Do not allocate a node port | Node port for the meta service |
| influxdb-enterprise-standby.meta.service.type | string | `"ClusterIP"` | Service type for the meta service |
| influxdb-enterprise-standby.meta.sharedSecret.secret | object | `{"key":"secret","name":"influxdb-enterprise-shared-secret"}` | Shared secret used by the internal API for JWT authentication between InfluxDB nodes. Must have a key named `secret` that should be a long, random string See [documentation for shared-internal-secret](https://docs.influxdata.com/enterprise_influxdb/v1/administration/configure/config-data-nodes/#meta-internal-shared-secret). |
| influxdb-enterprise-standby.meta.sharedSecret.secret.key | string | `"secret"` | Key within that secret that contains the shared secret |
| influxdb-enterprise-standby.meta.sharedSecret.secret.name | string | `"influxdb-enterprise-shared-secret"` | Name of the secret containing the shared secret |
| influxdb-enterprise-standby.meta.tolerations | list | `[]` | Tolerations for meta pods |
| influxdb-enterprise-standby.nameOverride | string | `""` | Override the base name for resources |
| influxdb-enterprise-standby.serviceAccount.annotations | object | `{}` | Annotations to add to the service account |
| influxdb-enterprise-standby.serviceAccount.create | bool | `false` | Whether to create a Kubernetes service account to run as |
| influxdb-enterprise-standby.serviceAccount.name | string | Name based on the chart fullname | Name of the Kubernetes service account to run as |
| influxdb-migration.affinity | object | `{}` | Affinity rules for the influxdb-migration deployment pod |
| influxdb-migration.image.pullPolicy | string | `"IfNotPresent"` | Pull policy for the influxdb-migration image |
| influxdb-migration.image.repository | string | `"ghcr.io/lsst-sqre/sasquatch"` | Image to use in the influxdb-migration deployment |
| influxdb-migration.image.tag | string | The appVersion of the chart | Tag of image to use |
| influxdb-migration.influxdb.host | string | `"usdf-rsp.slac.stanford.edu"` | Target InfluxDB host |
| influxdb-migration.influxdb.path | string | `"influxdb-enterprise-data"` | Target InfluxDB path |
| influxdb-migration.nodeSelector | object | `{}` | Node selection rules for the influxdb-migration deployment pod |
| influxdb-migration.podAnnotations | object | `{}` | Annotations for the influxdb-migration deployment pod |
| influxdb-migration.resources | object | `{}` | Resource limits and requests for the influxdb-migration deployment pod |
| influxdb-migration.tolerations | list | `[]` | Tolerations for the influxdb-migration deployment pod |
| influxdb-users.activeDeadlineSeconds | int | `300` | Maximum number of seconds a user-management Job may run |
| influxdb-users.backoffLimit | int | `10` | Number of times Kubernetes retries a failed user-management Job |
| influxdb-users.enabled | bool | `false` | Whether to manage the configured InfluxDB users |
| influxdb-users.fullnameOverride | string | `""` | Override the full name for resources |
| influxdb-users.image.pullPolicy | string | `"IfNotPresent"` | Pull policy for the InfluxDB image |
| influxdb-users.image.repository | string | `"influxdb"` | Docker repository for the InfluxDB Enterprise image |
| influxdb-users.image.tag | string | `appVersion` from `Chart.yaml` | InfluxDB image tag, without the `-data` suffix |
| influxdb-users.imagePullSecrets | list | `[]` | List of pull secrets needed for the InfluxDB image |
| influxdb-users.nameOverride | string | `""` | Override the base name for resources |
| influxdb-users.resources | object | `{"limits":{"cpu":"100m","memory":"50Mi"},"requests":{"cpu":"100m","memory":"50Mi"}}` | Kubernetes resource requests and limits for user-management containers |
| influxdb-users.targets | list | `[]` | InfluxDB targets and users to manage. Passwords must not contain single quotes or backslashes. |
| kafbat.affinity | object | `{}` | Affinity configuration |
| kafbat.cluster.name | string | `"sasquatch"` | Name of the Strimzi cluster. Synchronize this with the cluster name in the parent Sasquatch chart. |
| kafbat.image.pullPolicy | string | `"IfNotPresent"` | Image pull policy |
| kafbat.image.repository | string | `"ghcr.io/kafbat/kafka-ui"` | kafbat Docker image repository |
| kafbat.image.tag | string | `"v1.5.1"` | kafbat image version |
| kafbat.ingress.annotations | object | `{}` | Additional ingress annotations |
| kafbat.ingress.enabled | bool | `false` | Whether to enable the ingress |
| kafbat.ingress.path | string | `"/kafbat"` | Ingress path |
| kafbat.kafbatUser.securityProtocol | string | `"SSL"` | Kafka Security Protocol for user |
| kafbat.kafka.bootstrap | string | `"sasquatch-kafka-bootstrap.sasquatch:9093"` | Kafka bootstrap |
| kafbat.kafka.topicPrefixes | list | ["lsst"] | Kafka topic prefixes to filter topics by |
| kafbat.logging.appLevel | string | `"INFO"` | application logging level |
| kafbat.logging.uiLevel | string | `"INFO"` | UI logging level |
| kafbat.nodeSelector | object | `{}` | Node selector configuration |
| kafbat.podAnnotations | object | `{}` | Pod annotations |
| kafbat.replicaCount | int | `1` | Number of kafbat pods to run in the deployment. |
| kafbat.resources | object | See `values.yaml` | Kubernetes requests and limits for kafbat |
| kafbat.schemaRegistry | string | `"http://sasquatch-schema-registry.sasquatch:8081"` | The endpoint of Schema Registry |
| kafbat.server.maxInMemorySize | string | `"20MB"` | Spring code max in memory size. Increase to improve kafbat performance. |
| kafbat.server.pollingInterval | string | `"20"` | Polling interval to Kafka.  Increase to reduce kafbat load. |
| kafbat.server.port | int | `8080` | The web server port to listen on |
| kafbat.server.resourceLocking | bool | `true` | Sets Kafbat to read only |
| kafbat.server.servlet.contextPath | string | `"/kafbat"` | The context path to serve requests on |
| kafbat.service.annotations | object | `{}` | Additional annotations to add to the service |
| kafbat.service.port | int | `8080` | Service port |
| kafbat.tolerations | list | `[]` | Tolerations configuration |
| kafdrop.affinity | object | `{}` | Affinity configuration |
| kafdrop.cluster.name | string | `"sasquatch"` | Name of the Strimzi cluster. Synchronize this with the cluster name in the parent Sasquatch chart. |
| kafdrop.cmdArgs | string | See `values.yaml` | Command line arguments to Kafdrop |
| kafdrop.existingSecret | string | Do not use a secret | Existing Kubernetes secrect use to set kafdrop environment variables. Set `SCHEMAREGISTRY_AUTH` for basic auth credentials in the form `<username>:<password>` |
| kafdrop.host | string | `"localhost"` | The hostname to report for the RMI registry (used for JMX) |
| kafdrop.image.pullPolicy | string | `"IfNotPresent"` | Image pull policy |
| kafdrop.image.repository | string | `"obsidiandynamics/kafdrop"` | Kafdrop Docker image repository |
| kafdrop.image.tag | string | `"4.3.1"` | Kafdrop image version |
| kafdrop.ingress.annotations | object | `{}` | Additional ingress annotations |
| kafdrop.ingress.enabled | bool | `false` | Whether to enable the ingress |
| kafdrop.ingress.path | string | `"/kafdrop"` | Ingress path |
| kafdrop.jmx.port | int | `8686` | Port to use for JMX. If unspecified, JMX will not be exposed. |
| kafdrop.jvm.opts | string | `"-XX:-UseBASE64Intrinsics"` | JVM options |
| kafdrop.kafka.broker | string | `"sasquatch-kafka-bootstrap.sasquatch:9092"` | Bootstrap list of Kafka host/port pairs |
| kafdrop.kafka.topicPrefixes | list | ["lsst"] | Kafka topic prefixes to filter topics by |
| kafdrop.kafka.user | string | kafdrop | Kafdrop Kafka user |
| kafdrop.logging.kafdrop.config.level | string | `"WARN"` | Log level for Kafdrop config package logger (TRACE, DEBUG, INFO, WARN, ERROR) |
| kafdrop.logging.kafdrop.controller.level | string | `"INFO"` | Log level for Kafdrop controller package logger (TRACE, DEBUG, INFO, WARN, ERROR) |
| kafdrop.logging.kafdrop.level | string | `"INFO"` | Log level for Kafdrop package logger (TRACE, DEBUG, INFO, WARN, ERROR) |
| kafdrop.logging.kafdrop.service.level | string | `"INFO"` | Log level for Kafdrop service package logger (TRACE, DEBUG, INFO, WARN, ERROR) |
| kafdrop.logging.root.level | string | `"WARN"` | Log level for Kafdrop root logger (TRACE, DEBUG, INFO, WARN, ERROR) |
| kafdrop.nodeSelector | object | `{}` | Node selector configuration |
| kafdrop.podAnnotations | object | `{}` | Pod annotations |
| kafdrop.replicaCount | int | `1` | Number of kafdrop pods to run in the deployment. |
| kafdrop.resources | object | See `values.yaml` | Kubernetes requests and limits for Kafdrop |
| kafdrop.schemaregistry | string | `"http://sasquatch-schema-registry.sasquatch:8081"` | The endpoint of Schema Registry |
| kafdrop.server.port | int | `9000` | The web server port to listen on |
| kafdrop.server.servlet.contextPath | string | `"/kafdrop"` | The context path to serve requests on |
| kafdrop.service.annotations | object | `{}` | Additional annotations to add to the service |
| kafdrop.service.port | int | `9000` | Service port |
| kafdrop.tolerations | list | `[]` | Tolerations configuration |
| kafdrop-remote.affinity | object | `{}` | Affinity configuration |
| kafdrop-remote.cluster.name | string | `"sasquatch"` | Name of the Strimzi cluster. Synchronize this with the cluster name in the parent Sasquatch chart. |
| kafdrop-remote.cmdArgs | string | See `values.yaml` | Command line arguments to Kafdrop |
| kafdrop-remote.existingSecret | string | Do not use a secret | Existing Kubernetes secrect use to set kafdrop environment variables. Set `SCHEMAREGISTRY_AUTH` for basic auth credentials in the form `<username>:<password>` |
| kafdrop-remote.host | string | `"localhost"` | The hostname to report for the RMI registry (used for JMX) |
| kafdrop-remote.image.pullPolicy | string | `"IfNotPresent"` | Image pull policy |
| kafdrop-remote.image.repository | string | `"obsidiandynamics/kafdrop"` | Kafdrop Docker image repository |
| kafdrop-remote.image.tag | string | `"4.3.1"` | Kafdrop image version |
| kafdrop-remote.ingress.annotations | object | `{}` | Additional ingress annotations |
| kafdrop-remote.ingress.enabled | bool | `false` | Whether to enable the ingress |
| kafdrop-remote.ingress.path | string | `"/kafdrop"` | Ingress path |
| kafdrop-remote.jmx.port | int | `8686` | Port to use for JMX. If unspecified, JMX will not be exposed. |
| kafdrop-remote.jvm.opts | string | `"-XX:-UseBASE64Intrinsics"` | JVM options |
| kafdrop-remote.kafka.broker | string | `"sasquatch-kafka-bootstrap.sasquatch:9092"` | Bootstrap list of Kafka host/port pairs |
| kafdrop-remote.kafka.topicPrefixes | list | ["lsst"] | Kafka topic prefixes to filter topics by |
| kafdrop-remote.kafka.user | string | kafdrop | Kafdrop Kafka user |
| kafdrop-remote.logging.kafdrop.config.level | string | `"WARN"` | Log level for Kafdrop config package logger (TRACE, DEBUG, INFO, WARN, ERROR) |
| kafdrop-remote.logging.kafdrop.controller.level | string | `"INFO"` | Log level for Kafdrop controller package logger (TRACE, DEBUG, INFO, WARN, ERROR) |
| kafdrop-remote.logging.kafdrop.level | string | `"INFO"` | Log level for Kafdrop package logger (TRACE, DEBUG, INFO, WARN, ERROR) |
| kafdrop-remote.logging.kafdrop.service.level | string | `"INFO"` | Log level for Kafdrop service package logger (TRACE, DEBUG, INFO, WARN, ERROR) |
| kafdrop-remote.logging.root.level | string | `"WARN"` | Log level for Kafdrop root logger (TRACE, DEBUG, INFO, WARN, ERROR) |
| kafdrop-remote.nodeSelector | object | `{}` | Node selector configuration |
| kafdrop-remote.podAnnotations | object | `{}` | Pod annotations |
| kafdrop-remote.replicaCount | int | `1` | Number of kafdrop pods to run in the deployment. |
| kafdrop-remote.resources | object | See `values.yaml` | Kubernetes requests and limits for Kafdrop |
| kafdrop-remote.schemaregistry | string | `"http://sasquatch-schema-registry.sasquatch:8081"` | The endpoint of Schema Registry |
| kafdrop-remote.server.port | int | `9000` | The web server port to listen on |
| kafdrop-remote.server.servlet.contextPath | string | `"/kafdrop"` | The context path to serve requests on |
| kafdrop-remote.service.annotations | object | `{}` | Additional annotations to add to the service |
| kafdrop-remote.service.port | int | `9000` | Service port |
| kafdrop-remote.tolerations | list | `[]` | Tolerations configuration |
| kafka-connect-manager.cluster.name | string | `"sasquatch"` | Name used for the Kafka cluster, and used by Strimzi for many annotations |
| kafka-connect-manager.enabled | bool | `false` | Whether to enable Kafka Connect Manager |
| kafka-connect-manager.env.kafkaBrokerUrl | string | `"sasquatch-kafka-bootstrap.sasquatch:9092"` | Kafka broker URL |
| kafka-connect-manager.env.kafkaConnectUrl | string | `"http://sasquatch-connect-api.sasquatch:8083"` | Kafka connnect URL |
| kafka-connect-manager.env.kafkaUsername | string | `"kafka-connect-manager"` | Username for SASL authentication |
| kafka-connect-manager.image.pullPolicy | string | `"IfNotPresent"` | Pull policy for Kafka Connect Manager |
| kafka-connect-manager.image.repository | string | `"ghcr.io/lsst-sqre/kafkaconnect"` | Docker image to use for Kafka Connect Manager |
| kafka-connect-manager.image.tag | string | `"1.3.1"` | Docker tag to use for Kafka Connect Manager |
| kafka-connect-manager.influxdbSink.autoUpdate | bool | `true` | Whether to check for new Kafka topics |
| kafka-connect-manager.influxdbSink.checkInterval | string | `"15000"` | The interval, in milliseconds, to check for new topics and update the connector |
| kafka-connect-manager.influxdbSink.connectInfluxDb | string | `"efd"` | InfluxDB database to write to |
| kafka-connect-manager.influxdbSink.connectInfluxErrorPolicy | string | `"NOOP"` | Error policy, see connector documetation for details |
| kafka-connect-manager.influxdbSink.connectInfluxMaxRetries | string | `"10"` | The maximum number of times a message is retried |
| kafka-connect-manager.influxdbSink.connectInfluxRetryInterval | string | `"60000"` | The interval, in milliseconds, between retries. Only valid when the connectInfluxErrorPolicy is set to `RETRY`. |
| kafka-connect-manager.influxdbSink.connectInfluxUrl | string | `"http://sasquatch-influxdb.sasquatch:8086"` | InfluxDB URL |
| kafka-connect-manager.influxdbSink.connectProgressEnabled | bool | `false` | Enables the output for how many records have been processed |
| kafka-connect-manager.influxdbSink.connectors | object | See `values.yaml` | Connector instances to deploy. See `example` for the fields that can be set. |
| kafka-connect-manager.influxdbSink.excludedTopicsRegex | string | `""` | Regex to exclude topics from the list of selected topics from Kafka |
| kafka-connect-manager.influxdbSink.tasksMax | int | `1` | Maxium number of tasks to run the connector |
| kafka-connect-manager.influxdbSink.timestamp | string | `"private_efdStamp"` | Timestamp field to be used as the InfluxDB time. If not specified use `sys_time()`. |
| kafka-connect-manager.jdbcSink.autoCreate | string | `"true"` | Whether to automatically create the destination table |
| kafka-connect-manager.jdbcSink.autoEvolve | string | `"false"` | Whether to automatically add columns in the table schema |
| kafka-connect-manager.jdbcSink.batchSize | string | `"3000"` | Specifies how many records to attempt to batch together for insertion into the destination table |
| kafka-connect-manager.jdbcSink.connectionUrl | string | `"jdbc:postgresql://localhost:5432/mydb"` | Database connection URL |
| kafka-connect-manager.jdbcSink.dbTimezone | string | `"UTC"` | Name of the JDBC timezone that should be used in the connector when inserting time-based values |
| kafka-connect-manager.jdbcSink.enabled | bool | `false` | Whether the JDBC Sink connector is deployed |
| kafka-connect-manager.jdbcSink.insertMode | string | `"insert"` | The insertion mode to use. Supported modes are: `insert`, `upsert` and `update`. |
| kafka-connect-manager.jdbcSink.maxRetries | string | `"10"` | The maximum number of times to retry on errors before failing the task |
| kafka-connect-manager.jdbcSink.name | string | `"postgres-sink"` | Name of the connector to create |
| kafka-connect-manager.jdbcSink.retryBackoffMs | string | `"3000"` | The time in milliseconds to wait following an error before a retry attempt is made |
| kafka-connect-manager.jdbcSink.tableNameFormat | string | `"${topic}"` | A format string for the destination table name |
| kafka-connect-manager.jdbcSink.tasksMax | string | `"10"` | Number of Kafka Connect tasks |
| kafka-connect-manager.jdbcSink.topicRegex | string | `".*"` | Regex for selecting topics |
| kafka-connect-manager.s3Sink.behaviorOnNullValues | string | `"fail"` | How to handle records with a null value (for example, Kafka tombstone records). Valid options are `ignore` and `fail`. |
| kafka-connect-manager.s3Sink.checkInterval | string | `"15000"` | The interval, in milliseconds, to check for new topics and update the connector |
| kafka-connect-manager.s3Sink.enabled | bool | `false` | Whether the Amazon S3 Sink connector is deployed |
| kafka-connect-manager.s3Sink.excludedTopicRegex | string | `""` | Regex to exclude topics from the list of selected topics from Kafka |
| kafka-connect-manager.s3Sink.flushSize | string | `"1000"` | Number of records written to store before invoking file commits |
| kafka-connect-manager.s3Sink.locale | string | `"en-US"` | The locale to use when partitioning with TimeBasedPartitioner |
| kafka-connect-manager.s3Sink.name | string | `"s3-sink"` | Name of the connector to create |
| kafka-connect-manager.s3Sink.partitionDurationMs | string | `"3600000"` | The duration of a partition in milliseconds, used by TimeBasedPartitioner. Default is 1h for an hourly based partitioner |
| kafka-connect-manager.s3Sink.pathFormat | string | `"'year'=YYYY/'month'=MM/'day'=dd/'hour'=HH"` | Pattern used to format the path in the S3 object name |
| kafka-connect-manager.s3Sink.rotateIntervalMs | string | `"600000"` | The time interval in milliseconds to invoke file commits. Set to 10 minutes by default |
| kafka-connect-manager.s3Sink.s3BucketName | string | `""` | S3 bucket name. The bucket must already exist at the s3 provider |
| kafka-connect-manager.s3Sink.s3PartRetries | int | `3` | Maximum number of retry attempts for failed requests. Zero means no retries. |
| kafka-connect-manager.s3Sink.s3PartSize | int | `5242880` | The part size in S3 multi-part uploads. Valid values: [5242880,…,2147483647] |
| kafka-connect-manager.s3Sink.s3Region | string | `"us-east-1"` | S3 region |
| kafka-connect-manager.s3Sink.s3RetryBackoffMs | int | `200` | How long to wait in milliseconds before attempting the first retry of a failed S3 request |
| kafka-connect-manager.s3Sink.s3SchemaCompatibility | string | `"NONE"` | S3 schema compatibility |
| kafka-connect-manager.s3Sink.schemaCacheConfig | int | `5000` | The size of the schema cache used in the Avro converter |
| kafka-connect-manager.s3Sink.storeUrl | string | `""` | The object storage connection URL, for non-AWS s3 providers |
| kafka-connect-manager.s3Sink.tasksMax | int | `1` | Number of Kafka Connect tasks |
| kafka-connect-manager.s3Sink.timestampExtractor | string | `"Record"` | The extractor determines how to obtain a timestamp from each record |
| kafka-connect-manager.s3Sink.timestampField | string | `""` | The record field to be used as timestamp by the timestamp extractor. Only applies if timestampExtractor is set to RecordField. |
| kafka-connect-manager.s3Sink.timezone | string | `"UTC"` | The timezone to use when partitioning with TimeBasedPartitioner |
| kafka-connect-manager.s3Sink.topicsDir | string | `"topics"` | Top level directory to store the data ingested from Kafka |
| kafka-connect-manager.s3Sink.topicsRegex | string | `".*"` | Regex to select topics from Kafka |
| kapacitor.affinity | object | None, must be set if you want to control pod affinity | Affinity for pod assignment |
| kapacitor.namespaceOverride | string | `""` | Override the deployment namespace |
| kapacitor.override_config.toml | string | None, must be specified if you want to override default. | If specified, replace pod config with this TOML |
| kapacitor.persistence.accessMode | string | `"ReadWriteOnce"` | Access mode for persistent volume. Usually should be left alone. |
| kapacitor.persistence.existingClaim | string | `""` | If dynamic provisioning is disabled, use this PVC name for storage |
| kapacitor.persistence.storageClass | string | `nil` | If undefined or null, default provisioner (gp2 on AWS, standard on GKE, AWS & OpenStack); "-" disables dynamic provisioning |
| kapacitor.rbac | object | Enabled, cluster-scoped. See kapacitor `values.yaml` | Role based access control |
| kapacitor.service.type | string | `"ClusterIP"` | K8s Service type; expose (if desired) with LoadBalancer or NodePort |
| kapacitor.serviceAccount | object | Enabled. See kapacitor `values.yaml` | Service account |
| kapacitor.sidecar | object | See kapacitor `values.yaml` | Sidecars to collect the configmaps with specified label and mount their data into specified folders |
| kapacitor.tolerations | list | None, must be set if you want tolerations | Tolerations for pod assignment |
| obsenv.cluster.name | string | `"sasquatch"` | Name of the Strimzi cluster. Synchronize this with the cluster name in the parent Sasquatch chart. |
| obsforge.cluster.name | string | `"sasquatch"` | Name of the Strimzi cluster. Synchronize this with the cluster name in the parent Sasquatch chart. |
| obsloctap.cluster.name | string | `"sasquatch"` | Name of the Strimzi cluster. Synchronize this with the cluster name in the parent Sasquatch chart. |
| ppdbtap.cluster.name | string | `"sasquatch"` | Name of the Strimzi cluster. Synchronize this with the cluster name in the parent Sasquatch chart. |
| prompt-processing.cluster.name | string | `"sasquatch"` | Name of the Strimzi cluster. Synchronize this with the cluster name in the parent Sasquatch chart. |
| rest-proxy.affinity | object | `{}` | Affinity configuration |
| rest-proxy.configurationOverrides | object | See `values.yaml` | Kafka REST configuration options |
| rest-proxy.customEnv | object | `{}` | Kafka REST additional env variables |
| rest-proxy.heapOptions | string | `"-Xms8192M -Xmx8192M"` | Kafka REST proxy JVM Heap Option |
| rest-proxy.image.pullPolicy | string | `"IfNotPresent"` | Image pull policy |
| rest-proxy.image.repository | string | `"confluentinc/cp-kafka-rest"` | Kafka REST proxy image repository |
| rest-proxy.image.tag | string | `"8.4.1"` | Kafka REST proxy image tag |
| rest-proxy.ingress.annotations | object | `{"nginx.ingress.kubernetes.io/rewrite-target":"/$2"}` | Annotations that will be added to the Ingress resource |
| rest-proxy.ingress.anonymous | bool | false | Whether to enable anonymous access to the REST proxy |
| rest-proxy.ingress.enabled | bool | `false` | Whether to enable the ingress for the REST proxy |
| rest-proxy.ingress.path | string | `"/sasquatch-rest-proxy(/|$)(.*)"` | Ingress path @default - `"/sasquatch-rest-proxy(/|$)(.*)"` |
| rest-proxy.kafka.bootstrapServers | string | `"SASL_PLAINTEXT://sasquatch-kafka-bootstrap.sasquatch:9092"` | Kafka bootstrap servers, use the internal listerner on port 9092 with SASL connection |
| rest-proxy.kafka.cluster.name | string | `"sasquatch"` | Name of the Strimzi Kafka cluster. |
| rest-proxy.kafka.topicPrefixes | list | `[]` | List of topic prefixes to use when exposing Kafka topics to the REST Proxy v2 API. |
| rest-proxy.kafka.topics | list | `[]` | List of Kafka topics to create via Strimzi. Alternatively topics can be created using the REST Proxy v3 API. |
| rest-proxy.nodeSelector | object | `{}` | Node selector configuration |
| rest-proxy.podAnnotations | object | `{}` | Pod annotations |
| rest-proxy.replicaCount | int | `3` | Number of Kafka REST proxy pods to run in the deployment |
| rest-proxy.resources | object | See `values.yaml` | Kubernetes requests and limits for the Kafka REST proxy |
| rest-proxy.schemaregistry.url | string | `"http://sasquatch-schema-registry.sasquatch:8081"` | Schema registry URL |
| rest-proxy.service.port | int | `8082` | Kafka REST proxy service port |
| rest-proxy.tolerations | list | `[]` | Tolerations configuration |
| schema-registry.cluster.name | string | `"sasquatch"` | Name of the Strimzi cluster used by the Schema Registry. |
| schema-registry.compatibilityLevel | string | `"none"` | Compatibility level for the Schema Registry. Options are: none, backward, backward_transitive, forward, forward_transitive, full, and full_transitive. |
| schema-registry.groupId | string | The chart fullname | Kafka consumer group ID used by this Schema Registry cluster. Defaults to the chart fullname so that multiple Registry clusters can share Kafka. |
| schema-registry.image.repository | string | `"confluentinc/cp-schema-registry"` | Docker image for the Confluent Schema Registry. |
| schema-registry.image.tag | string | `"8.4.1"` | Docker image tag for the Confluent Schema Registry. |
| schema-registry.ingress.annotations | object | `{"nginx.ingress.kubernetes.io/rewrite-target":"/$2"}` | Annotations that will be added to the Ingress resource |
| schema-registry.ingress.anonymous | bool | false | Whether to enable anonymous access to the Schema Registry |
| schema-registry.ingress.enabled | bool | `false` | Whether to enable an ingress for the Schema Registry |
| schema-registry.ingress.path | string | `"/schema-registry(/|$)(.*)"` | Path for the ingress |
| schema-registry.replicas | int | 3 | Number of Schema Registry replicas to deploy. |
| schema-registry.resources | object | See `values.yaml` | Kubernetes requests and limits for the Schema Registry |
| schema-registry.topic.create | bool | `true` | Whether to create the registry topic using a Strimzi KafkaTopic resource. |
| schema-registry.topic.name | string | `"registry-schemas"` | Name of the Kafka topic used by the Schema Registry to store schemas. |
| schema-registry-remote.cluster.name | string | `"sasquatch"` | Name of the Strimzi cluster used by the Schema Registry. |
| schema-registry-remote.compatibilityLevel | string | `"none"` | Compatibility level for the Schema Registry. Options are: none, backward, backward_transitive, forward, forward_transitive, full, and full_transitive. |
| schema-registry-remote.groupId | string | The chart fullname | Kafka consumer group ID used by this Schema Registry cluster. Defaults to the chart fullname so that multiple Registry clusters can share Kafka. |
| schema-registry-remote.image.repository | string | `"confluentinc/cp-schema-registry"` | Docker image for the Confluent Schema Registry. |
| schema-registry-remote.image.tag | string | `"8.4.1"` | Docker image tag for the Confluent Schema Registry. |
| schema-registry-remote.ingress.annotations | object | `{"nginx.ingress.kubernetes.io/rewrite-target":"/$2"}` | Annotations that will be added to the Ingress resource |
| schema-registry-remote.ingress.anonymous | bool | false | Whether to enable anonymous access to the Schema Registry |
| schema-registry-remote.ingress.enabled | bool | `false` | Whether to enable an ingress for the Schema Registry |
| schema-registry-remote.ingress.path | string | `"/schema-registry(/|$)(.*)"` | Path for the ingress |
| schema-registry-remote.replicas | int | 3 | Number of Schema Registry replicas to deploy. |
| schema-registry-remote.resources | object | See `values.yaml` | Kubernetes requests and limits for the Schema Registry |
| schema-registry-remote.topic.create | bool | `true` | Whether to create the registry topic using a Strimzi KafkaTopic resource. |
| schema-registry-remote.topic.name | string | `"registry-schemas"` | Name of the Kafka topic used by the Schema Registry to store schemas. |
| scimma.cluster.name | string | `"sasquatch"` | Name of the Strimzi cluster. Synchronize this with the cluster name in the parent Sasquatch chart. |
| square-events.cluster.name | string | `"sasquatch"` |  |
| square-events.topics.slackViewSubmission.retentionMs | int | `1800000` | Retention period, in milliseconds, for the Slack `view_submission` interaction topic. These events drive project creation in templatebot, so retaining them well beyond the other Squarebot topics keeps the payload of a failed creation available for debugging and replay. |
| strimzi-kafka.broker.affinity | object | `{"podAntiAffinity":{"requiredDuringSchedulingIgnoredDuringExecution":[{"labelSelector":{"matchExpressions":[{"key":"strimzi.io/pool-name","operator":"In","values":["kafka"]}]},"topologyKey":"kubernetes.io/hostname"}]}}` | Affinity for broker pod assignment |
| strimzi-kafka.broker.backup | bool | `false` | Whether to label the broker PVCs for backup by k8up, enabled on the summit and base environments |
| strimzi-kafka.broker.enabled | bool | `false` | Enable node pool for the kafka brokers |
| strimzi-kafka.broker.name | string | `"kafka"` | Node pool name |
| strimzi-kafka.broker.nodeIds | string | `"[0,1,2]"` | IDs to assign to the brokers |
| strimzi-kafka.broker.replicas | int | `3` | Number of Kafka broker replicas to run |
| strimzi-kafka.broker.resources | object | `{"limits":{"cpu":2,"memory":"8Gi"},"requests":{"cpu":1,"memory":"4Gi"}}` | Kubernetes resources for the brokers |
| strimzi-kafka.broker.storage.size | string | `"1.5Ti"` | Storage size for the brokers |
| strimzi-kafka.broker.storage.storageClassName | string | None, use the default storage class | Storage class to use when requesting persistent volumes |
| strimzi-kafka.broker.terminationGracePeriodSeconds | int | `180` |  |
| strimzi-kafka.broker.tolerations | list | `[]` | Tolerations for broker pod assignment |
| strimzi-kafka.brokerMigration.affinity | object | `{"podAntiAffinity":{"requiredDuringSchedulingIgnoredDuringExecution":[{"labelSelector":{"matchExpressions":[{"key":"app.kubernetes.io/name","operator":"In","values":["kafka"]}]},"topologyKey":"kubernetes.io/hostname"}]}}` | Affinity for Kafka broker pod assignment |
| strimzi-kafka.brokerMigration.enabled | bool | `false` | Whether to enable another node pool to migrate the kafka brokers to |
| strimzi-kafka.brokerMigration.name | string | `"broker-migration"` | Name of the node pool |
| strimzi-kafka.brokerMigration.nodeIDs | string | `"[6,7,8]"` | IDs to assign to the brokers |
| strimzi-kafka.brokerMigration.rebalance.avoidBrokers | list | `[0,1,2]` | Brokers to avoid during rebalancing These are the brokers you are migrating from and you want to remove after the migration is complete. |
| strimzi-kafka.brokerMigration.rebalance.enabled | bool | `false` | Whether to rebalance the kafka cluster |
| strimzi-kafka.brokerMigration.size | string | `"1.5Ti"` | Storage size for the brokers |
| strimzi-kafka.brokerMigration.storageClassName | string | None, use the default storage class | Storage class name for the brokers |
| strimzi-kafka.brokerMigration.tolerations | list | `[]` | Tolerations for Kafka broker pod assignment |
| strimzi-kafka.cluster.monitorLabel | object | `{}` | Site wide label required for gathering Prometheus metrics if they are enabled |
| strimzi-kafka.cluster.name | string | `"sasquatch"` | Name used for the Kafka cluster, and used by Strimzi for many annotations |
| strimzi-kafka.connect.config."key.converter" | string | `"io.confluent.connect.avro.AvroConverter"` | Set the converter for the message ke |
| strimzi-kafka.connect.config."key.converter.schema.registry.url" | string | `"http://sasquatch-schema-registry.sasquatch:8081"` | URL for the schema registry |
| strimzi-kafka.connect.config."key.converter.schemas.enable" | bool | `true` | Enable converted schemas for the message key |
| strimzi-kafka.connect.config."value.converter" | string | `"io.confluent.connect.avro.AvroConverter"` | Converter for the message value |
| strimzi-kafka.connect.config."value.converter.schema.registry.url" | string | `"http://sasquatch-schema-registry.sasquatch:8081"` | URL for the schema registry |
| strimzi-kafka.connect.config."value.converter.schemas.enable" | bool | `true` | Enable converted schemas for the message value |
| strimzi-kafka.connect.enabled | bool | `false` | Enable Kafka Connect |
| strimzi-kafka.connect.image | string | `"ghcr.io/lsst-sqre/strimzi-0.47.0-kafka-4.0.0:tickets-DM-43491"` | Custom strimzi-kafka image with connector plugins used by sasquatch |
| strimzi-kafka.connect.replicas | int | `3` | Number of Kafka Connect replicas to run |
| strimzi-kafka.connect.resources | object | See `values.yaml` | Kubernetes requests and limits for Kafka Connect |
| strimzi-kafka.controller.affinity | object | `{"podAntiAffinity":{"requiredDuringSchedulingIgnoredDuringExecution":[{"labelSelector":{"matchExpressions":[{"key":"strimzi.io/pool-name","operator":"In","values":["controller"]}]},"topologyKey":"kubernetes.io/hostname"}]}}` | Affinity for controller pod assignment |
| strimzi-kafka.controller.backup | bool | `false` | Whether to label the controller PVCs for backup by k8up, enabled on the summit and base environments |
| strimzi-kafka.controller.enabled | bool | `false` | Enable node pool for the kafka controllers |
| strimzi-kafka.controller.nodeIds | string | `"[3,4,5]"` | IDs to assign to the controllers |
| strimzi-kafka.controller.replicas | int | `3` | Number of kafka controllers to run |
| strimzi-kafka.controller.resources | object | `{"limits":{"cpu":"1","memory":"4Gi"},"requests":{"cpu":"500m","memory":"2Gi"}}` | Kubernetes resources for the controllers |
| strimzi-kafka.controller.storage.size | string | `"20Gi"` | Storage size for the controllers |
| strimzi-kafka.controller.storage.storageClassName | string | None, use the default storage class | Storage class to use when requesting persistent volumes |
| strimzi-kafka.controller.terminationGracePeriodSeconds | int | `180` |  |
| strimzi-kafka.controller.tolerations | list | `[]` | Tolerations for controller pod assignment |
| strimzi-kafka.cruiseControl.enabled | bool | `false` | Enable cruise control (required for broker migration and rebalancing) |
| strimzi-kafka.cruiseControl.maxReplicasPerBroker | int | `20000` | Maximum number of replicas per broker |
| strimzi-kafka.cruiseControl.metricsConfig.enabled | bool | `false` | Enable metrics generation |
| strimzi-kafka.jvmOptions | object | `{}` | Allow specification of JVM options for both controllers and brokers |
| strimzi-kafka.kafka.config."log.retention.minutes" | int | 4320 minutes (3 days) | Number of days for a topic's data to be retained |
| strimzi-kafka.kafka.config."message.max.bytes" | int | `10485760` | The largest record batch size allowed by Kafka |
| strimzi-kafka.kafka.config."offsets.retention.minutes" | int | 4320 minutes (3 days) | Number of minutes for a consumer group's offsets to be retained |
| strimzi-kafka.kafka.config."replica.fetch.max.bytes" | int | `10485760` | The number of bytes of messages to attempt to fetch for each partition |
| strimzi-kafka.kafka.externalListener.bootstrap.allocateLoadBalancerNodePorts | bool | true | Whether to allocate NodePort automatically for the Service with type LoadBalancer. |
| strimzi-kafka.kafka.externalListener.bootstrap.annotations | object | `{}` | Annotations that will be added to the Ingress, Route, or Service resource |
| strimzi-kafka.kafka.externalListener.bootstrap.host | string | Do not configure TLS | Name used for TLS hostname verification |
| strimzi-kafka.kafka.externalListener.bootstrap.loadBalancerIP | string | Do not request a load balancer IP | Request this load balancer IP. See `values.yaml` for more discussion |
| strimzi-kafka.kafka.externalListener.brokers | list | `[]` | Brokers configuration. _host_ is used in the brokers' advertised.brokers configuration and for TLS hostname verification.  The format is a list of maps. |
| strimzi-kafka.kafka.externalListener.filterIpSources.enabled | bool | `false` | Whether filter IP Sources is enabled |
| strimzi-kafka.kafka.externalListener.filterIpSources.loadBalancerSourceRanges | string | `""` | IP ranges to filter |
| strimzi-kafka.kafka.externalListener.tls.certIssuerName | string | `"letsencrypt-dns"` | Name of a ClusterIssuer capable of provisioning a TLS certificate for the broker |
| strimzi-kafka.kafka.externalListener.tls.enabled | bool | `false` | Whether TLS encryption is enabled |
| strimzi-kafka.kafka.externalListener.tls.renewal.enabled | bool | `false` | Whether to enable cronjob to fix the schedule for TLS bimonthly certificate renewal. |
| strimzi-kafka.kafka.externalListener.tls.renewal.image.repository | string | `"quay.io/jetstack/cmctl"` | cmctl image |
| strimzi-kafka.kafka.externalListener.tls.renewal.image.tag | string | `"v2.6.2"` | cmctl image tag |
| strimzi-kafka.kafka.externalListener.tls.renewal.renewBefore | string | `"480h"` | If the cronjob fails to run when scheduled, renew anyway 20 days before expiration |
| strimzi-kafka.kafka.externalListener.tls.renewal.schedule | string | `"0 8 2 */2 *"` | Cron schedule for the renewal. It runs the 2nd of every other month at 8:00 AM Chile time. |
| strimzi-kafka.kafka.externalListener.tls.renewal.timeZone | string | `"America/Santiago"` | Time zone for `schedule` |
| strimzi-kafka.kafka.listeners.external.enabled | bool | `false` | Whether external listener is enabled |
| strimzi-kafka.kafka.listeners.plain.enabled | bool | `false` | Whether internal plaintext listener is enabled |
| strimzi-kafka.kafka.listeners.tls.enabled | bool | `false` | Whether internal TLS listener is enabled |
| strimzi-kafka.kafka.maintenanceTimeWindows | string | `"0 0 12-13 ? * *"` | 09:00–11:00 CLT (UTC−3) |
| strimzi-kafka.kafka.metadataVersion | string | `nil` | The KRaft metadata version used by the Kafka cluster. If the property is not set, it defaults to the metadata version that corresponds to the version property. |
| strimzi-kafka.kafka.metricsConfig.enabled | bool | `false` | Whether metric configuration is enabled |
| strimzi-kafka.kafka.metricsConfig.includeTopicMetrics | bool | `false` | Include per topic metrics in Jmx Exporter |
| strimzi-kafka.kafka.minInsyncReplicas | int | `2` | The minimum number of in-sync replicas that must be available for the producer to successfully send records Cannot be greater than the number of replicas. |
| strimzi-kafka.kafka.pauseReconciliation | bool | `false` | If Strimzi reconciliation of this resource should be paused: https://strimzi.io/docs/operators/latest/full/deploying#proc-pausing-reconciliation-str |
| strimzi-kafka.kafka.replicationFactor | int | `3` | Topic Replication Factor.  The number of copies of topic data that are maintained. |
| strimzi-kafka.kafka.version | string | `"4.1.0"` | Version of Kafka to deploy |
| strimzi-kafka.kafkaExporter.enableSaramaLogging | bool | `false` | Enable Sarama logging for pod |
| strimzi-kafka.kafkaExporter.enabled | bool | `false` | Enable Kafka exporter |
| strimzi-kafka.kafkaExporter.groupRegex | string | `".*"` | Consumer groups to monitor |
| strimzi-kafka.kafkaExporter.logging | string | `"info"` | Logging level |
| strimzi-kafka.kafkaExporter.resources | object | See `values.yaml` | Kubernetes requests and limits for the Kafka exporter |
| strimzi-kafka.kafkaExporter.showAllOffsets | bool | `true` | Whether to show all offsets or just offsets from connected groups |
| strimzi-kafka.kafkaExporter.topicRegex | string | `".*"` | Kafka topics to monitor |
| strimzi-kafka.mirrormaker2.enabled | bool | `false` | Enable replication from the source cluster |
| strimzi-kafka.mirrormaker2.replicas | int | `3` | Number of Mirror Maker replicas to run |
| strimzi-kafka.mirrormaker2.replication.offset | string | earliest | Offset reset policy for the Mirror Maker consumer. Options are 'earliest' and 'latest'. |
| strimzi-kafka.mirrormaker2.replication.offsetSyncsTopicLocation | string | source | The location (source/target) of the offset-syncs topic. |
| strimzi-kafka.mirrormaker2.replication.policy.class | string | org.apache.kafka.connect.mirror.IdentityReplicationPolicy | Replication policy. |
| strimzi-kafka.mirrormaker2.replication.policy.separator | string | No separator, topic names are preserved when IdentityReplicationPolicy is used. | Convention used for the replicated topic name when the DefaultReplicationPolicy replication policy is used. |
| strimzi-kafka.mirrormaker2.resources | object | `{"limits":{"cpu":1,"memory":"4Gi"},"requests":{"cpu":"500m","memory":"2Gi"}}` | Kubernetes resources for MirrorMaker2 |
| strimzi-kafka.mirrormaker2.source.alias | string | None, must be set if enabled | Source cluster alias. Used to identify the source cluster in MirrorMaker2 configuration. The alias is also added as a prefix to the replicated topics when the DefaultReplicationPolicy replication policy is used. |
| strimzi-kafka.mirrormaker2.source.bootstrapServer | string | None, must be set if enabled | Source cluster bootstrap server address |
| strimzi-kafka.mirrormaker2.source.topicsPattern | string | `"registry-schemas, lsst.sal.*"` | Topic replication from the source cluster defined as a comma-separated list or regular expression pattern |
| strimzi-kafka.mirrormaker2.target.alias | string | target | Target cluster alias. Used to identify the target cluster in MirrorMaker2 configuration. |
| strimzi-kafka.registry.ingress.annotations | object | `{}` | Annotations that will be added to the Ingress resource |
| strimzi-kafka.registry.ingress.enabled | bool | `false` | Whether to enable an ingress for the Schema Registry |
| strimzi-kafka.registry.ingress.hostname | string | None, must be set if ingress is enabled | Hostname for the Schema Registry |
| strimzi-kafka.registry.resources | object | See `values.yaml` | Kubernetes requests and limits for the Schema Registry |
| strimzi-kafka.registry.schemaTopic | string | `"registry-schemas"` | Name of the topic used by the Schema Registry |
| strimzi-kafka.superusers | list | `["kafka-admin"]` | A list of usernames for users who should have global admin permissions. These users will be created, along with their credentials. |
| strimzi-kafka.users.replicator.enabled | bool | `false` | Enable user replicator (used by Mirror Maker 2 and required at both source and target clusters) |
| strimzi-kafka.users.telegraf.enabled | bool | `false` | Enable user telegraf (deployed by parent Sasquatch chart) |
| tap.cluster.name | string | `"sasquatch"` | Name of the Strimzi cluster. Synchronize this with the cluster name in the parent Sasquatch chart. |
| telegraf.affinity | object | `{}` | Affinity for pod assignment |
| telegraf.args | list | `[]` | Arguments passed to the Telegraf agent on startup |
| telegraf.enabled | bool | `false` | Wether Telegraf is enabled |
| telegraf.env | list | See `values.yaml` | Telegraf agent environment variables |
| telegraf.envFromSecret | string | `""` | Name of the secret with values to be added to the environment. |
| telegraf.image.pullPolicy | string | `"IfNotPresent"` | Image pull policy |
| telegraf.image.repo | string | `"docker.io/library/telegraf"` | Telegraf image repository |
| telegraf.image.tag | string | The appVersion of the chart | Telegraf image tag |
| telegraf.imagePullSecrets | list | `[]` | Secret names to use for Docker pulls |
| telegraf.influxdb.urls | list | `["http://sasquatch-influxdb.sasquatch:8086"]` | URL of the InfluxDB v1 instance to write to |
| telegraf.kafkaConsumers.test.collection_jitter | string | "0s" | Data collection jitter. This is used to jitter the collection by a random amount. Each plugin will sleep for a random time within jitter before collecting. |
| telegraf.kafkaConsumers.test.compression_codec | int | 3 | Compression codec. 0 : None, 1 : Gzip, 2 : Snappy, 3 : LZ4, 4 : ZSTD |
| telegraf.kafkaConsumers.test.consumer_fetch_default | string | "1MB" | Maximum amount of data the server should return for a fetch request. |
| telegraf.kafkaConsumers.test.data_format | string | `"avro"` | Input data format. Supported values are `avro` and `json_v2`. |
| telegraf.kafkaConsumers.test.database | string | `""` | Name of the InfluxDB v1 database to write to (required) |
| telegraf.kafkaConsumers.test.debug | bool | false | Run Telegraf in debug mode. |
| telegraf.kafkaConsumers.test.enabled | bool | `false` | Enable the Telegraf Kafka consumer. |
| telegraf.kafkaConsumers.test.fields | list | `[]` | List of Avro fields to be recorded as InfluxDB fields.  If not specified, any Avro field that is not marked as a tag will become an InfluxDB field. |
| telegraf.kafkaConsumers.test.flush_interval | string | "10s" | Data flushing interval for all outputs. Don’t set this below interval. Maximum flush_interval is flush_interval + flush_jitter |
| telegraf.kafkaConsumers.test.flush_jitter | string | "0s" | Jitter the flush interval by a random amount. This is primarily to avoid large write spikes for users running a large number of telegraf instances. |
| telegraf.kafkaConsumers.test.max_processing_time | string | "1s" | Maximum processing time for a single message. |
| telegraf.kafkaConsumers.test.max_undelivered_messages | int | 10000 | Maximum number of undelivered messages. Should be a multiple of metric_batch_size, setting it too low may never flush the broker's messages. |
| telegraf.kafkaConsumers.test.measurementRenameRegex | list | `[]` | List of regular expression renames applied to measurement names before writing to InfluxDB. Each entry has a `pattern` and a `replacement`. |
| telegraf.kafkaConsumers.test.metric_batch_size | int | 1000 | Sends metrics to the output in batches of at most metric_batch_size metrics. |
| telegraf.kafkaConsumers.test.metric_buffer_limit | int | 100000 | Caches metric_buffer_limit metrics for each output, and flushes this buffer on a successful write. This should be a multiple of metric_batch_size and could not be less than 2 times metric_batch_size. |
| telegraf.kafkaConsumers.test.offset | string | `"oldest"` | Kafka consumer offset. Possible values are `oldest` and `newest`. |
| telegraf.kafkaConsumers.test.precision | string | "1us" | Data precision. |
| telegraf.kafkaConsumers.test.replicaCount | int | `1` | Number of Telegraf Kafka consumer replicas. Increase this value to increase the consumer throughput. |
| telegraf.kafkaConsumers.test.tags | list | `[]` | List of input fields to be recorded as InfluxDB tags.  The input fields specified as tags will be converted to strings before ingestion into InfluxDB. |
| telegraf.kafkaConsumers.test.timestamp_field | string | `"private_efdStamp"` | Input field to be used as the InfluxDB timestamp (optional).  If unspecified or set to the empty string, Telegraf will use the time it received the measurement. |
| telegraf.kafkaConsumers.test.timestamp_format | string | `"unix"` | Timestamp format. Possible values are `unix` (the default if unset) a timestamp in seconds since the Unix epoch, `unix_ms` (milliseconds), `unix_us` (microsseconds), or `unix_ns` (nanoseconds). |
| telegraf.kafkaConsumers.test.topicDiscovery.enabled | bool | `false` | Discover Kafka topics dynamically for this consumer. When enabled, topicRegexps is ignored. |
| telegraf.kafkaConsumers.test.topicDiscovery.excludePrefixes | list | `[]` | Case-sensitive literal topic prefixes to exclude. Exclusions take precedence over inclusions. |
| telegraf.kafkaConsumers.test.topicDiscovery.includePrefixes | list | `[]` | Case-sensitive literal topic prefixes to include. A topic matching any prefix is included. |
| telegraf.kafkaConsumers.test.topicDiscovery.refreshInterval | string | `"30s"` | How often to refresh the discovered Kafka topic list. This must be a positive number followed by `s`, `m`, or `h`. |
| telegraf.kafkaConsumers.test.topicRegexps | list | `[".*Test"]` | List of regular expressions to specify the Kafka topics consumed by this agent. |
| telegraf.kafkaConsumers.test.union_field_separator | string | `""` | Union field separator: if a single Avro field is flattened into more than one InfluxDB field (e.g. an array `a`, with four members, would yield `a0`, `a1`, `a2`, `a3`; if the field separator were `_`, these would be `a_0`...`a_3`. |
| telegraf.kafkaConsumers.test.union_mode | string | `"nullable"` | Union mode: this can be one of `flatten`, `nullable`, or `any`. See `values.yaml` for extensive discussion. |
| telegraf.kafkaConsumers.test_json_v2.compression_codec | int | `3` |  |
| telegraf.kafkaConsumers.test_json_v2.data_format | string | `"json_v2"` |  |
| telegraf.kafkaConsumers.test_json_v2.database | string | `""` |  |
| telegraf.kafkaConsumers.test_json_v2.enabled | bool | `false` |  |
| telegraf.kafkaConsumers.test_json_v2.offset | string | `"oldest"` |  |
| telegraf.kafkaConsumers.test_json_v2.replicaCount | int | `1` |  |
| telegraf.kafkaConsumers.test_json_v2.tags[0] | string | `"tag"` |  |
| telegraf.kafkaConsumers.test_json_v2.timestamp_field | string | `"timestamp"` |  |
| telegraf.kafkaConsumers.test_json_v2.timestamp_format | string | `"unix"` |  |
| telegraf.kafkaConsumers.test_json_v2.topicRegexps[0] | string | `".*JsonV2Test"` |  |
| telegraf.kafkaVersion | string | `"4.0.0"` |  |
| telegraf.nodeSelector | object | `{}` | Node labels for pod assignment |
| telegraf.podAnnotations | object | `{}` | Annotations for the Telegraf pods |
| telegraf.podLabels | object | `{}` | Labels for the Telegraf pods |
| telegraf.registry.url | string | `"http://sasquatch-schema-registry.sasquatch:8081"` | Schema Registry URL |
| telegraf.resources | object | See `values.yaml` | Kubernetes resources requests and limits |
| telegraf.tolerations | list | `[]` | Tolerations for pod assignment |
| telegraf.topicDiscovery.image.pullPolicy | string | `"IfNotPresent"` | Kafka topic discovery sidecar image pull policy |
| telegraf.topicDiscovery.image.repo | string | `"ghcr.io/lsst-sqre/sasquatch"` | Kafka topic discovery sidecar image repository |
| telegraf.topicDiscovery.image.tag | string | `"1.5.0"` | Kafka topic discovery sidecar image tag |
| telegraf.topicDiscovery.resources | object | See `values.yaml` | Kubernetes resources requests and limits for topic discovery sidecars |
| telegraf-local.affinity | object | `{}` | Affinity for pod assignment |
| telegraf-local.args | list | `[]` | Arguments passed to the Telegraf agent on startup |
| telegraf-local.enabled | bool | `false` | Wether Telegraf is enabled |
| telegraf-local.env | list | See `values.yaml` | Telegraf agent environment variables |
| telegraf-local.envFromSecret | string | `""` | Name of the secret with values to be added to the environment. |
| telegraf-local.image.pullPolicy | string | `"IfNotPresent"` | Image pull policy |
| telegraf-local.image.repo | string | `"docker.io/library/telegraf"` | Telegraf image repository |
| telegraf-local.image.tag | string | The appVersion of the chart | Telegraf image tag |
| telegraf-local.imagePullSecrets | list | `[]` | Secret names to use for Docker pulls |
| telegraf-local.influxdb.urls | list | `["http://sasquatch-influxdb.sasquatch:8086"]` | URL of the InfluxDB v1 instance to write to |
| telegraf-local.kafkaConsumers.test.collection_jitter | string | "0s" | Data collection jitter. This is used to jitter the collection by a random amount. Each plugin will sleep for a random time within jitter before collecting. |
| telegraf-local.kafkaConsumers.test.compression_codec | int | 3 | Compression codec. 0 : None, 1 : Gzip, 2 : Snappy, 3 : LZ4, 4 : ZSTD |
| telegraf-local.kafkaConsumers.test.consumer_fetch_default | string | "1MB" | Maximum amount of data the server should return for a fetch request. |
| telegraf-local.kafkaConsumers.test.data_format | string | `"avro"` | Input data format. Supported values are `avro` and `json_v2`. |
| telegraf-local.kafkaConsumers.test.database | string | `""` | Name of the InfluxDB v1 database to write to (required) |
| telegraf-local.kafkaConsumers.test.debug | bool | false | Run Telegraf in debug mode. |
| telegraf-local.kafkaConsumers.test.enabled | bool | `false` | Enable the Telegraf Kafka consumer. |
| telegraf-local.kafkaConsumers.test.fields | list | `[]` | List of Avro fields to be recorded as InfluxDB fields.  If not specified, any Avro field that is not marked as a tag will become an InfluxDB field. |
| telegraf-local.kafkaConsumers.test.flush_interval | string | "10s" | Data flushing interval for all outputs. Don’t set this below interval. Maximum flush_interval is flush_interval + flush_jitter |
| telegraf-local.kafkaConsumers.test.flush_jitter | string | "0s" | Jitter the flush interval by a random amount. This is primarily to avoid large write spikes for users running a large number of telegraf instances. |
| telegraf-local.kafkaConsumers.test.max_processing_time | string | "1s" | Maximum processing time for a single message. |
| telegraf-local.kafkaConsumers.test.max_undelivered_messages | int | 10000 | Maximum number of undelivered messages. Should be a multiple of metric_batch_size, setting it too low may never flush the broker's messages. |
| telegraf-local.kafkaConsumers.test.measurementRenameRegex | list | `[]` | List of regular expression renames applied to measurement names before writing to InfluxDB. Each entry has a `pattern` and a `replacement`. |
| telegraf-local.kafkaConsumers.test.metric_batch_size | int | 1000 | Sends metrics to the output in batches of at most metric_batch_size metrics. |
| telegraf-local.kafkaConsumers.test.metric_buffer_limit | int | 100000 | Caches metric_buffer_limit metrics for each output, and flushes this buffer on a successful write. This should be a multiple of metric_batch_size and could not be less than 2 times metric_batch_size. |
| telegraf-local.kafkaConsumers.test.offset | string | `"oldest"` | Kafka consumer offset. Possible values are `oldest` and `newest`. |
| telegraf-local.kafkaConsumers.test.precision | string | "1us" | Data precision. |
| telegraf-local.kafkaConsumers.test.replicaCount | int | `1` | Number of Telegraf Kafka consumer replicas. Increase this value to increase the consumer throughput. |
| telegraf-local.kafkaConsumers.test.tags | list | `[]` | List of input fields to be recorded as InfluxDB tags.  The input fields specified as tags will be converted to strings before ingestion into InfluxDB. |
| telegraf-local.kafkaConsumers.test.timestamp_field | string | `"private_efdStamp"` | Input field to be used as the InfluxDB timestamp (optional).  If unspecified or set to the empty string, Telegraf will use the time it received the measurement. |
| telegraf-local.kafkaConsumers.test.timestamp_format | string | `"unix"` | Timestamp format. Possible values are `unix` (the default if unset) a timestamp in seconds since the Unix epoch, `unix_ms` (milliseconds), `unix_us` (microsseconds), or `unix_ns` (nanoseconds). |
| telegraf-local.kafkaConsumers.test.topicDiscovery.enabled | bool | `false` | Discover Kafka topics dynamically for this consumer. When enabled, topicRegexps is ignored. |
| telegraf-local.kafkaConsumers.test.topicDiscovery.excludePrefixes | list | `[]` | Case-sensitive literal topic prefixes to exclude. Exclusions take precedence over inclusions. |
| telegraf-local.kafkaConsumers.test.topicDiscovery.includePrefixes | list | `[]` | Case-sensitive literal topic prefixes to include. A topic matching any prefix is included. |
| telegraf-local.kafkaConsumers.test.topicDiscovery.refreshInterval | string | `"30s"` | How often to refresh the discovered Kafka topic list. This must be a positive number followed by `s`, `m`, or `h`. |
| telegraf-local.kafkaConsumers.test.topicRegexps | list | `[".*Test"]` | List of regular expressions to specify the Kafka topics consumed by this agent. |
| telegraf-local.kafkaConsumers.test.union_field_separator | string | `""` | Union field separator: if a single Avro field is flattened into more than one InfluxDB field (e.g. an array `a`, with four members, would yield `a0`, `a1`, `a2`, `a3`; if the field separator were `_`, these would be `a_0`...`a_3`. |
| telegraf-local.kafkaConsumers.test.union_mode | string | `"nullable"` | Union mode: this can be one of `flatten`, `nullable`, or `any`. See `values.yaml` for extensive discussion. |
| telegraf-local.kafkaConsumers.test_json_v2.compression_codec | int | `3` |  |
| telegraf-local.kafkaConsumers.test_json_v2.data_format | string | `"json_v2"` |  |
| telegraf-local.kafkaConsumers.test_json_v2.database | string | `""` |  |
| telegraf-local.kafkaConsumers.test_json_v2.enabled | bool | `false` |  |
| telegraf-local.kafkaConsumers.test_json_v2.offset | string | `"oldest"` |  |
| telegraf-local.kafkaConsumers.test_json_v2.replicaCount | int | `1` |  |
| telegraf-local.kafkaConsumers.test_json_v2.tags[0] | string | `"tag"` |  |
| telegraf-local.kafkaConsumers.test_json_v2.timestamp_field | string | `"timestamp"` |  |
| telegraf-local.kafkaConsumers.test_json_v2.timestamp_format | string | `"unix"` |  |
| telegraf-local.kafkaConsumers.test_json_v2.topicRegexps[0] | string | `".*JsonV2Test"` |  |
| telegraf-local.kafkaVersion | string | `"4.0.0"` |  |
| telegraf-local.nodeSelector | object | `{}` | Node labels for pod assignment |
| telegraf-local.podAnnotations | object | `{}` | Annotations for the Telegraf pods |
| telegraf-local.podLabels | object | `{}` | Labels for the Telegraf pods |
| telegraf-local.registry.url | string | `"http://sasquatch-schema-registry.sasquatch:8081"` | Schema Registry URL |
| telegraf-local.resources | object | See `values.yaml` | Kubernetes resources requests and limits |
| telegraf-local.tolerations | list | `[]` | Tolerations for pod assignment |
| telegraf-local.topicDiscovery.image.pullPolicy | string | `"IfNotPresent"` | Kafka topic discovery sidecar image pull policy |
| telegraf-local.topicDiscovery.image.repo | string | `"ghcr.io/lsst-sqre/sasquatch"` | Kafka topic discovery sidecar image repository |
| telegraf-local.topicDiscovery.image.tag | string | `"1.5.0"` | Kafka topic discovery sidecar image tag |
| telegraf-local.topicDiscovery.resources | object | See `values.yaml` | Kubernetes resources requests and limits for topic discovery sidecars |
| telegraf-standby.affinity | object | `{}` | Affinity for pod assignment |
| telegraf-standby.args | list | `[]` | Arguments passed to the Telegraf agent on startup |
| telegraf-standby.enabled | bool | `false` | Wether Telegraf is enabled |
| telegraf-standby.env | list | See `values.yaml` | Telegraf agent environment variables |
| telegraf-standby.envFromSecret | string | `""` | Name of the secret with values to be added to the environment. |
| telegraf-standby.image.pullPolicy | string | `"IfNotPresent"` | Image pull policy |
| telegraf-standby.image.repo | string | `"docker.io/library/telegraf"` | Telegraf image repository |
| telegraf-standby.image.tag | string | The appVersion of the chart | Telegraf image tag |
| telegraf-standby.imagePullSecrets | list | `[]` | Secret names to use for Docker pulls |
| telegraf-standby.influxdb.urls | list | `["http://sasquatch-influxdb.sasquatch:8086"]` | URL of the InfluxDB v1 instance to write to |
| telegraf-standby.kafkaConsumers.test.collection_jitter | string | "0s" | Data collection jitter. This is used to jitter the collection by a random amount. Each plugin will sleep for a random time within jitter before collecting. |
| telegraf-standby.kafkaConsumers.test.compression_codec | int | 3 | Compression codec. 0 : None, 1 : Gzip, 2 : Snappy, 3 : LZ4, 4 : ZSTD |
| telegraf-standby.kafkaConsumers.test.consumer_fetch_default | string | "1MB" | Maximum amount of data the server should return for a fetch request. |
| telegraf-standby.kafkaConsumers.test.data_format | string | `"avro"` | Input data format. Supported values are `avro` and `json_v2`. |
| telegraf-standby.kafkaConsumers.test.database | string | `""` | Name of the InfluxDB v1 database to write to (required) |
| telegraf-standby.kafkaConsumers.test.debug | bool | false | Run Telegraf in debug mode. |
| telegraf-standby.kafkaConsumers.test.enabled | bool | `false` | Enable the Telegraf Kafka consumer. |
| telegraf-standby.kafkaConsumers.test.fields | list | `[]` | List of Avro fields to be recorded as InfluxDB fields.  If not specified, any Avro field that is not marked as a tag will become an InfluxDB field. |
| telegraf-standby.kafkaConsumers.test.flush_interval | string | "10s" | Data flushing interval for all outputs. Don’t set this below interval. Maximum flush_interval is flush_interval + flush_jitter |
| telegraf-standby.kafkaConsumers.test.flush_jitter | string | "0s" | Jitter the flush interval by a random amount. This is primarily to avoid large write spikes for users running a large number of telegraf instances. |
| telegraf-standby.kafkaConsumers.test.max_processing_time | string | "1s" | Maximum processing time for a single message. |
| telegraf-standby.kafkaConsumers.test.max_undelivered_messages | int | 10000 | Maximum number of undelivered messages. Should be a multiple of metric_batch_size, setting it too low may never flush the broker's messages. |
| telegraf-standby.kafkaConsumers.test.measurementRenameRegex | list | `[]` | List of regular expression renames applied to measurement names before writing to InfluxDB. Each entry has a `pattern` and a `replacement`. |
| telegraf-standby.kafkaConsumers.test.metric_batch_size | int | 1000 | Sends metrics to the output in batches of at most metric_batch_size metrics. |
| telegraf-standby.kafkaConsumers.test.metric_buffer_limit | int | 100000 | Caches metric_buffer_limit metrics for each output, and flushes this buffer on a successful write. This should be a multiple of metric_batch_size and could not be less than 2 times metric_batch_size. |
| telegraf-standby.kafkaConsumers.test.offset | string | `"oldest"` | Kafka consumer offset. Possible values are `oldest` and `newest`. |
| telegraf-standby.kafkaConsumers.test.precision | string | "1us" | Data precision. |
| telegraf-standby.kafkaConsumers.test.replicaCount | int | `1` | Number of Telegraf Kafka consumer replicas. Increase this value to increase the consumer throughput. |
| telegraf-standby.kafkaConsumers.test.tags | list | `[]` | List of input fields to be recorded as InfluxDB tags.  The input fields specified as tags will be converted to strings before ingestion into InfluxDB. |
| telegraf-standby.kafkaConsumers.test.timestamp_field | string | `"private_efdStamp"` | Input field to be used as the InfluxDB timestamp (optional).  If unspecified or set to the empty string, Telegraf will use the time it received the measurement. |
| telegraf-standby.kafkaConsumers.test.timestamp_format | string | `"unix"` | Timestamp format. Possible values are `unix` (the default if unset) a timestamp in seconds since the Unix epoch, `unix_ms` (milliseconds), `unix_us` (microsseconds), or `unix_ns` (nanoseconds). |
| telegraf-standby.kafkaConsumers.test.topicDiscovery.enabled | bool | `false` | Discover Kafka topics dynamically for this consumer. When enabled, topicRegexps is ignored. |
| telegraf-standby.kafkaConsumers.test.topicDiscovery.excludePrefixes | list | `[]` | Case-sensitive literal topic prefixes to exclude. Exclusions take precedence over inclusions. |
| telegraf-standby.kafkaConsumers.test.topicDiscovery.includePrefixes | list | `[]` | Case-sensitive literal topic prefixes to include. A topic matching any prefix is included. |
| telegraf-standby.kafkaConsumers.test.topicDiscovery.refreshInterval | string | `"30s"` | How often to refresh the discovered Kafka topic list. This must be a positive number followed by `s`, `m`, or `h`. |
| telegraf-standby.kafkaConsumers.test.topicRegexps | list | `[".*Test"]` | List of regular expressions to specify the Kafka topics consumed by this agent. |
| telegraf-standby.kafkaConsumers.test.union_field_separator | string | `""` | Union field separator: if a single Avro field is flattened into more than one InfluxDB field (e.g. an array `a`, with four members, would yield `a0`, `a1`, `a2`, `a3`; if the field separator were `_`, these would be `a_0`...`a_3`. |
| telegraf-standby.kafkaConsumers.test.union_mode | string | `"nullable"` | Union mode: this can be one of `flatten`, `nullable`, or `any`. See `values.yaml` for extensive discussion. |
| telegraf-standby.kafkaConsumers.test_json_v2.compression_codec | int | `3` |  |
| telegraf-standby.kafkaConsumers.test_json_v2.data_format | string | `"json_v2"` |  |
| telegraf-standby.kafkaConsumers.test_json_v2.database | string | `""` |  |
| telegraf-standby.kafkaConsumers.test_json_v2.enabled | bool | `false` |  |
| telegraf-standby.kafkaConsumers.test_json_v2.offset | string | `"oldest"` |  |
| telegraf-standby.kafkaConsumers.test_json_v2.replicaCount | int | `1` |  |
| telegraf-standby.kafkaConsumers.test_json_v2.tags[0] | string | `"tag"` |  |
| telegraf-standby.kafkaConsumers.test_json_v2.timestamp_field | string | `"timestamp"` |  |
| telegraf-standby.kafkaConsumers.test_json_v2.timestamp_format | string | `"unix"` |  |
| telegraf-standby.kafkaConsumers.test_json_v2.topicRegexps[0] | string | `".*JsonV2Test"` |  |
| telegraf-standby.kafkaVersion | string | `"4.0.0"` |  |
| telegraf-standby.nodeSelector | object | `{}` | Node labels for pod assignment |
| telegraf-standby.podAnnotations | object | `{}` | Annotations for the Telegraf pods |
| telegraf-standby.podLabels | object | `{}` | Labels for the Telegraf pods |
| telegraf-standby.registry.url | string | `"http://sasquatch-schema-registry.sasquatch:8081"` | Schema Registry URL |
| telegraf-standby.resources | object | See `values.yaml` | Kubernetes resources requests and limits |
| telegraf-standby.tolerations | list | `[]` | Tolerations for pod assignment |
| telegraf-standby.topicDiscovery.image.pullPolicy | string | `"IfNotPresent"` | Kafka topic discovery sidecar image pull policy |
| telegraf-standby.topicDiscovery.image.repo | string | `"ghcr.io/lsst-sqre/sasquatch"` | Kafka topic discovery sidecar image repository |
| telegraf-standby.topicDiscovery.image.tag | string | `"1.5.0"` | Kafka topic discovery sidecar image tag |
| telegraf-standby.topicDiscovery.resources | object | See `values.yaml` | Kubernetes resources requests and limits for topic discovery sidecars |
