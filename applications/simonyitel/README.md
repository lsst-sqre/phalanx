# simonyitel

Deployment for the Simonyi Survey Telescope CSCs

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| global.controlSystem.appNamespace | string | Set by ArgoCD | Application namespace for the control system deployment |
| global.controlSystem.imageTag | string | Set by ArgoCD | Image tag for the control system deployment |
| global.controlSystem.kafkaBrokerAddress | string | Set by ArgoCD | Kafka broker address for the control system deployment |
| global.controlSystem.kafkaTopicReplicationFactor | string | Set by ArgoCD | Kafka topic replication factor for control system topics |
| global.controlSystem.s3EndpointUrl | string | Set by ArgoCD | S3 endpoint (LFA) for the control system deployment |
| global.controlSystem.schemaRegistryUrl | string | Set by ArgoCD | Schema registry URL for the control system deployment |
| global.controlSystem.siteTag | string | Set by ArgoCD | Site tag for the control system deployment |
| global.controlSystem.topicName | string | Set by ArgoCD | Topic name tag for the control system deployment |
| global.host | string | Set by Argo CD | Host name for ingress |
| global.vaultSecretsPath | string | Set by Argo CD | Base path for Vault secrets |
| ccheaderservice.enabled | bool | `false` | Enable the CCHeaderService CSC |
| ccoods.enabled | bool | `false` | Enable the CCOODS CSC |
| lasertracker1-sim.enabled | bool | `false` | Enable the LaserTracker:1 simulator CSC |
| lasertracker1.enabled | bool | `false` | Enable the LaserTracker:1 CSC |
| mtaircompressor1-sim.enabled | bool | `false` | Enable the MTAirCompressor:1 simulator CSC |
| mtaircompressor1.enabled | bool | `false` | Enable the MTAirCompressor:1 CSC |
| mtaircompressor2-sim.enabled | bool | `false` | Enable the MTAirCompressor:2 simulator CSC |
| mtaircompressor2.enabled | bool | `false` | Enable the MTAirCompressor:2 CSC |
| mtcamhexapod-sim.enabled | bool | `false` | Enable the MTHexapod:1 simulator CSC |
| mtcamhexapod.enabled | bool | `false` | Enable the MTHexapod:1 CSC |
| mtdome-sim.enabled | bool | `false` | Enable the MTDome simulator CSC |
| mtdome.enabled | bool | `false` | Enable the MTDome CSC |
| mtheaderservice-sim.enabled | bool | `false` | Enable the MTHeaderService simulator CSC |
| mtheaderservice.enabled | bool | `false` | Enable the MTHeaderService CSC |
| mtm1m3-sim.enabled | bool | `false` | Enable the MTM1M3 simulator CSC |
| mtm1m3.enabled | bool | `false` | Enable the MTM1M3 hardware simulator CSC |
| mtm1m3ts-sim.enabled | bool | `false` | Enable the MTM1M3TS simulator CSC |
| mtm2-hwsim.enabled | bool | `false` | Enable the MTM2 hardware simulator CSC |
| mtm2-sim.enabled | bool | `false` | Enable the MTM2 simulator CSC |
| mtm2.enabled | bool | `false` | Enable the MTM2 CSC |
| mtm2hexapod-sim.enabled | bool | `false` | Enable the MTHexapod:2 simulator CSC |
| mtm2hexapod.enabled | bool | `false` | Enable the MTHexapod:2 CSC |
| mtmount-sim.enabled | bool | `false` | Enable the MTMount simulator CSC |
| mtmount.enabled | bool | `false` | Enable the MTMount CSC |
| mtoods.enabled | bool | `false` | Enable the MTOODS simulator CSC |
| mtrotator-sim.enabled | bool | `false` | Enable the MTRotator simulator CSC |
| mtrotator.enabled | bool | `false` | Enable the MTRotator CSC |
| mtvms-m1m3-sim.enabled | bool | `false` | Enable the MTVMS:1 simulator CSC |
| vmslogger.enabled | bool | `false` | Enable the VMS loggers |
| wfoods.enabled | bool | `false` | Enable the WFOODS simulator CSC |
| vmslogger.affinity | object | `{}` | Affinity rules for the logger pods |
| vmslogger.command | list | `["vmslogger"]` | Command used to start the logger. The device name and config file arguments are appended automatically. |
| vmslogger.image.pullPolicy | string | `"Always"` | The policy to apply when pulling an image for deployment |
| vmslogger.image.repository | string | `""` | The Docker registry name of the container image to run vmslogger in |
| vmslogger.image.revision | int | `nil` | The cycle revision to add to the image tag |
| vmslogger.image.tag | string | `""` | Image tag. If empty, uses `global.controlSystem.imageTag` |
| vmslogger.lfaCredentialsKey | string | `"lfa-credentials.ini"` | Name of the key in the namespace secret holding the LFA S3 credentials |
| vmslogger.logger | object | `{"h5py":true,"rotate":"1D","template":"${name}/%Y/%m/%d/VMS-${name}-%Y-%m-%dT%H:%M:%S.hdf","workdir":"/lsst/data"}` | Logger section of the vmslogger configuration file |
| vmslogger.loggers | list | `[]` | List of VMS devices to run a logger for. Each entry needs a `name` (used in resource names) and a `device` (M1M3, M2 or Rotator). |
| vmslogger.nodeSelector | object | `{}` | Node selector for the logger pods |
| vmslogger.resources | object | `{}` | Resources (CPU, memory) for each logger container |
| vmslogger.s3 | object | `{"bucket_name":"","delete":true,"prefix":"VMS","profile":""}` | S3 section of the vmslogger configuration file |
| vmslogger.storage | object | `{"accessMode":"ReadWriteOnce","claimSize":"20Gi","storageClass":"rook-ceph-block"}` | Persistent volume used as a buffer before files are pushed to the LFA |
| vmslogger.tolerations | list | `[]` | Tolerations for the logger pods |
