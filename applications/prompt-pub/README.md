# prompt-pub

Manages the lifecycle of Butler Prompt Data Products as they move from the embargo repo to publication for end users.

## Source Code

* <https://github.com/lsst-dm/prompt_publication_service>

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| affinity | object | `{}` | Affinity rules for the prompt-pub statefulset pod |
| alloyDbProxy.config.instanceUri | string | `""` | Uri for Allow DB instance |
| alloyDbProxy.image.pullPolicy | string | `"IfNotPresent"` | Pull policy for the allow db proxy image |
| alloyDbProxy.image.repository | string | `"gcr.io/alloydb-connectors/alloydb-auth-proxy"` | Image to use for alloy db proxy |
| alloyDbProxy.image.tag | string | `"1.18.0"` | Tag of image to use |
| alloyDbProxy.resources | object | See `values.yaml` | Resource limits and requests for the alloy db proxy pod |
| global.host | string | Set by Argo CD | Host name for ingress |
| global.repertoireUrl | string | Set by Argo CD | Base URL for Repertoire discovery API |
| global.vaultSecretsPath | string | Set by Argo CD | Base path for Vault secrets |
| image.pullPolicy | string | `"IfNotPresent"` | Pull policy for the prompt-pub image |
| image.repository | string | `"ghcr.io/lsst-dm/prompt_publication_service"` | Image to use in the prompt-pub deployment |
| image.tag | string | The appVersion of the chart | Tag of image to use |
| middleware.defaultPostgresUser | string | `"prompt_pub"` | Postgres username to use for connections to Butler databases when the Butler config does not specify one. |
| middleware.lsstResources.awsProfile | string | `"embargo"` | AWS profile name to use for the embargo S3 endpoint |
| middleware.lsstResources.numWorkers | int | `4` | Sets the number of concurrent Butler file transfers per process.  Setting it explicitly here because this value is nondeterministic if you don’t assign something, but the exact value isn’t that critical. |
| middleware.lsstResources.s3EndpointEmbargo | string | `"https://sdfembs3.sdf.slac.stanford.edu"` | S3 endpoint URL for Embargo |
| nodeSelector | object | `{}` | Node selection rules for the prompt-pub statefulset pod |
| podAnnotations | object | `{"prometheus.io/port":"8000","prometheus.io/scrape":"true"}` | Annotations for the prompt-pub statefulset pod |
| publication.butlerWriterKafka.address | string | `"prompt-kafka-kafka-bootstrap.prompt-kafka:9092"` | Address to Butler Writer Kafka |
| publication.butlerWriterKafka.groupId | string | `"prompt-publication"` | Kafka Consumer Group ID |
| publication.butlerWriterKafka.logLevel | string | `"INFO"` | Python log level to use for aiokafka |
| publication.butlerWriterKafka.topic | string | `"butler-writer-ingestion-events"` | Butler Writer Kafka Topic.  Equal to kafka.outputTopic from the butler-writer-service app |
| publication.butlerWriterKafka.username | string | `"prompt-publication-consumer"` | Kafka Consumer User Name |
| publication.embargoBatchFileDir | string | `""` |  |
| publication.googleIntRepoSchema | string | `"prompt"` | Name of the Postgres schema holding the Butler registry for the Google Cloud data-int prompt repo |
| publication.repos.embargo | string | `""` | Path to Embargo Butler config |
| publication.repos.main | string | `""` | Path to Main Butler config |
| publication.repos.promptPrep | string | `""` | Path to Prompt Prep repo config |
| publication.stateDB | string | `""` | Postgres database for holding publication state |
| replicaCount | int | `1` | Number of statefulset pods to start |
| resources | object | See `values.yaml` | Resource limits and requests for the prompt-pub statefulset pod |
| scaleReplica.downSchedule | string | `"30 21 * * *"` | Time in Cron format to scale down replica in UTC |
| scaleReplica.enabled | bool | `false` | Enable scale up and down of prompt pub statefulset on a schedule |
| scaleReplica.upSchedule | string | `"0 12 * * *"` | Time to Cron format scale up replica in UTC |
| securityContext.runAsUser | int | `48045` | UID the prompt-pub container runs as (rubinppb in prod) |
| tolerations | list | `[]` | Tolerations for the prompt-pub deployment pod |
