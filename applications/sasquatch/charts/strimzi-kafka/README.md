# strimzi-kafka

A subchart to deploy Strimzi Kafka components for Sasquatch.

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| broker.affinity | object | `{"podAntiAffinity":{"requiredDuringSchedulingIgnoredDuringExecution":[{"labelSelector":{"matchExpressions":[{"key":"strimzi.io/pool-name","operator":"In","values":["kafka"]}]},"topologyKey":"kubernetes.io/hostname"}]}}` | Affinity for broker pod assignment |
| broker.backup | bool | `false` | Whether to label the broker PVCs for backup by k8up, enabled on the summit and base environments |
| broker.enabled | bool | `false` | Enable node pool for the kafka brokers |
| broker.name | string | `"kafka"` | Node pool name |
| broker.nodeIds | string | `"[0,1,2]"` | IDs to assign to the brokers |
| broker.replicas | int | `3` | Number of Kafka broker replicas to run |
| broker.resources | object | `{"limits":{"cpu":2,"memory":"8Gi"},"requests":{"cpu":1,"memory":"4Gi"}}` | Kubernetes resources for the brokers |
| broker.storage.size | string | `"1.5Ti"` | Storage size for the brokers |
| broker.storage.storageClassName | string | None, use the default storage class | Storage class to use when requesting persistent volumes |
| broker.terminationGracePeriodSeconds | int | `180` |  |
| broker.tolerations | list | `[]` | Tolerations for broker pod assignment |
| brokerMigration.affinity | object | `{"podAntiAffinity":{"requiredDuringSchedulingIgnoredDuringExecution":[{"labelSelector":{"matchExpressions":[{"key":"app.kubernetes.io/name","operator":"In","values":["kafka"]}]},"topologyKey":"kubernetes.io/hostname"}]}}` | Affinity for Kafka broker pod assignment |
| brokerMigration.enabled | bool | `false` | Whether to enable another node pool to migrate the kafka brokers to |
| brokerMigration.name | string | `"broker-migration"` | Name of the node pool |
| brokerMigration.nodeIDs | string | `"[6,7,8]"` | IDs to assign to the brokers |
| brokerMigration.rebalance.avoidBrokers | list | `[0,1,2]` | Brokers to avoid during rebalancing These are the brokers you are migrating from and you want to remove after the migration is complete. |
| brokerMigration.rebalance.enabled | bool | `false` | Whether to rebalance the kafka cluster |
| brokerMigration.size | string | `"1.5Ti"` | Storage size for the brokers |
| brokerMigration.storageClassName | string | None, use the default storage class | Storage class name for the brokers |
| brokerMigration.tolerations | list | `[]` | Tolerations for Kafka broker pod assignment |
| cluster.monitorLabel | object | `{}` | Site wide label required for gathering Prometheus metrics if they are enabled |
| cluster.name | string | `"sasquatch"` | Name used for the Kafka cluster, and used by Strimzi for many annotations |
| connect.config."key.converter" | string | `"io.confluent.connect.avro.AvroConverter"` | Set the converter for the message ke |
| connect.config."key.converter.schema.registry.url" | string | `"http://sasquatch-schema-registry.sasquatch:8081"` | URL for the schema registry |
| connect.config."key.converter.schemas.enable" | bool | `true` | Enable converted schemas for the message key |
| connect.config."value.converter" | string | `"io.confluent.connect.avro.AvroConverter"` | Converter for the message value |
| connect.config."value.converter.schema.registry.url" | string | `"http://sasquatch-schema-registry.sasquatch:8081"` | URL for the schema registry |
| connect.config."value.converter.schemas.enable" | bool | `true` | Enable converted schemas for the message value |
| connect.enabled | bool | `false` | Enable Kafka Connect |
| connect.image | string | `"ghcr.io/lsst-sqre/strimzi-0.47.0-kafka-4.0.0:tickets-DM-43491"` | Custom strimzi-kafka image with connector plugins used by sasquatch |
| connect.replicas | int | `3` | Number of Kafka Connect replicas to run |
| connect.resources | object | See `values.yaml` | Kubernetes requests and limits for Kafka Connect |
| controller.affinity | object | `{"podAntiAffinity":{"requiredDuringSchedulingIgnoredDuringExecution":[{"labelSelector":{"matchExpressions":[{"key":"strimzi.io/pool-name","operator":"In","values":["controller"]}]},"topologyKey":"kubernetes.io/hostname"}]}}` | Affinity for controller pod assignment |
| controller.backup | bool | `false` | Whether to label the controller PVCs for backup by k8up, enabled on the summit and base environments |
| controller.enabled | bool | `false` | Enable node pool for the kafka controllers |
| controller.nodeIds | string | `"[3,4,5]"` | IDs to assign to the controllers |
| controller.replicas | int | `3` | Number of kafka controllers to run |
| controller.resources | object | `{"limits":{"cpu":"1","memory":"4Gi"},"requests":{"cpu":"500m","memory":"2Gi"}}` | Kubernetes resources for the controllers |
| controller.storage.size | string | `"20Gi"` | Storage size for the controllers |
| controller.storage.storageClassName | string | None, use the default storage class | Storage class to use when requesting persistent volumes |
| controller.terminationGracePeriodSeconds | int | `180` |  |
| controller.tolerations | list | `[]` | Tolerations for controller pod assignment |
| cruiseControl.enabled | bool | `false` | Enable cruise control (required for broker migration and rebalancing) |
| cruiseControl.maxReplicasPerBroker | int | `20000` | Maximum number of replicas per broker |
| cruiseControl.metricsConfig.enabled | bool | `false` | Enable metrics generation |
| jvmOptions | object | `{}` | Allow specification of JVM options for both controllers and brokers |
| kafka.config."log.retention.minutes" | int | 4320 minutes (3 days) | Number of days for a topic's data to be retained |
| kafka.config."message.max.bytes" | int | `10485760` | The largest record batch size allowed by Kafka |
| kafka.config."offsets.retention.minutes" | int | 4320 minutes (3 days) | Number of minutes for a consumer group's offsets to be retained |
| kafka.config."replica.fetch.max.bytes" | int | `10485760` | The number of bytes of messages to attempt to fetch for each partition |
| kafka.externalListener.bootstrap.allocateLoadBalancerNodePorts | bool | true | Whether to allocate NodePort automatically for the Service with type LoadBalancer. |
| kafka.externalListener.bootstrap.annotations | object | `{}` | Annotations that will be added to the Ingress, Route, or Service resource |
| kafka.externalListener.bootstrap.host | string | Do not configure TLS | Name used for TLS hostname verification |
| kafka.externalListener.bootstrap.loadBalancerIP | string | Do not request a load balancer IP | Request this load balancer IP. See `values.yaml` for more discussion |
| kafka.externalListener.brokers | list | `[]` | Brokers configuration. _host_ is used in the brokers' advertised.brokers configuration and for TLS hostname verification.  The format is a list of maps. |
| kafka.externalListener.filterIpSources.enabled | bool | `false` | Whether filter IP Sources is enabled |
| kafka.externalListener.filterIpSources.loadBalancerSourceRanges | string | `""` | IP ranges to filter |
| kafka.externalListener.tls.certIssuerName | string | `"letsencrypt-dns"` | Name of a ClusterIssuer capable of provisioning a TLS certificate for the broker |
| kafka.externalListener.tls.enabled | bool | `false` | Whether TLS encryption is enabled |
| kafka.externalListener.tls.renewal.enabled | bool | `false` | Whether to enable cronjob to fix the schedule for TLS bimonthly certificate renewal. |
| kafka.externalListener.tls.renewal.image.repository | string | `"quay.io/jetstack/cmctl"` | cmctl image |
| kafka.externalListener.tls.renewal.image.tag | string | `"v2.6.2"` | cmctl image tag |
| kafka.externalListener.tls.renewal.renewBefore | string | `"480h"` | If the cronjob fails to run when scheduled, renew anyway 20 days before expiration |
| kafka.externalListener.tls.renewal.schedule | string | `"0 8 2 */2 *"` | Cron schedule for the renewal. It runs the 2nd of every other month at 8:00 AM Chile time. |
| kafka.externalListener.tls.renewal.timeZone | string | `"America/Santiago"` | Time zone for `schedule` |
| kafka.listeners.external.enabled | bool | `false` | Whether external listener is enabled |
| kafka.listeners.plain.enabled | bool | `false` | Whether internal plaintext listener is enabled |
| kafka.listeners.tls.enabled | bool | `false` | Whether internal TLS listener is enabled |
| kafka.maintenanceTimeWindows | string | `"0 0 12-13 ? * *"` | 09:00–11:00 CLT (UTC−3) |
| kafka.metadataVersion | string | `nil` | The KRaft metadata version used by the Kafka cluster. If the property is not set, it defaults to the metadata version that corresponds to the version property. |
| kafka.metricsConfig.enabled | bool | `false` | Whether metric configuration is enabled |
| kafka.metricsConfig.includeTopicMetrics | bool | `false` | Include per topic metrics in Jmx Exporter |
| kafka.minInsyncReplicas | int | `2` | The minimum number of in-sync replicas that must be available for the producer to successfully send records Cannot be greater than the number of replicas. |
| kafka.pauseReconciliation | bool | `false` | If Strimzi reconciliation of this resource should be paused: https://strimzi.io/docs/operators/latest/full/deploying#proc-pausing-reconciliation-str |
| kafka.replicationFactor | int | `3` | Topic Replication Factor.  The number of copies of topic data that are maintained. |
| kafka.version | string | `"4.1.0"` | Version of Kafka to deploy |
| kafkaExporter.enableSaramaLogging | bool | `false` | Enable Sarama logging for pod |
| kafkaExporter.enabled | bool | `false` | Enable Kafka exporter |
| kafkaExporter.groupRegex | string | `".*"` | Consumer groups to monitor |
| kafkaExporter.logging | string | `"info"` | Logging level |
| kafkaExporter.resources | object | See `values.yaml` | Kubernetes requests and limits for the Kafka exporter |
| kafkaExporter.showAllOffsets | bool | `true` | Whether to show all offsets or just offsets from connected groups |
| kafkaExporter.topicRegex | string | `".*"` | Kafka topics to monitor |
| mirrormaker2.enabled | bool | `false` | Enable replication from the source cluster |
| mirrormaker2.replicas | int | `3` | Number of Mirror Maker replicas to run |
| mirrormaker2.replication.offset | string | earliest | Offset reset policy for the Mirror Maker consumer. Options are 'earliest' and 'latest'. |
| mirrormaker2.replication.offsetSyncsTopicLocation | string | source | The location (source/target) of the offset-syncs topic. |
| mirrormaker2.replication.policy.class | string | org.apache.kafka.connect.mirror.IdentityReplicationPolicy | Replication policy. |
| mirrormaker2.replication.policy.separator | string | No separator, topic names are preserved when IdentityReplicationPolicy is used. | Convention used for the replicated topic name when the DefaultReplicationPolicy replication policy is used. |
| mirrormaker2.resources | object | `{"limits":{"cpu":1,"memory":"4Gi"},"requests":{"cpu":"500m","memory":"2Gi"}}` | Kubernetes resources for MirrorMaker2 |
| mirrormaker2.source.alias | string | None, must be set if enabled | Source cluster alias. Used to identify the source cluster in MirrorMaker2 configuration. The alias is also added as a prefix to the replicated topics when the DefaultReplicationPolicy replication policy is used. |
| mirrormaker2.source.bootstrapServer | string | None, must be set if enabled | Source cluster bootstrap server address |
| mirrormaker2.source.topicsPattern | string | `"registry-schemas, lsst.sal.*"` | Topic replication from the source cluster defined as a comma-separated list or regular expression pattern |
| mirrormaker2.target.alias | string | target | Target cluster alias. Used to identify the target cluster in MirrorMaker2 configuration. |
| registry.ingress.annotations | object | `{}` | Annotations that will be added to the Ingress resource |
| registry.ingress.enabled | bool | `false` | Whether to enable an ingress for the Schema Registry |
| registry.ingress.hostname | string | None, must be set if ingress is enabled | Hostname for the Schema Registry |
| registry.resources | object | See `values.yaml` | Kubernetes requests and limits for the Schema Registry |
| registry.schemaTopic | string | `"registry-schemas"` | Name of the topic used by the Schema Registry |
| superusers | list | `["kafka-admin"]` | A list of usernames for users who should have global admin permissions. These users will be created, along with their credentials. |
| users.replicator.enabled | bool | `false` | Enable user replicator (used by Mirror Maker 2 and required at both source and target clusters) |
| users.telegraf.enabled | bool | `false` | Enable user telegraf (deployed by parent Sasquatch chart) |
