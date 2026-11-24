# vmslogger

VMS loggers that record VMS telemetry and push the files to the LFA

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| affinity | object | `{}` | Affinity rules for the logger pods |
| command | list | `["vmslogger"]` | Command used to start the logger. The device name and config file arguments are appended automatically. |
| image.pullPolicy | string | `"Always"` | The policy to apply when pulling an image for deployment |
| image.repository | string | `""` | The Docker registry name of the container image to run vmslogger in |
| image.revision | int | `nil` | The cycle revision to add to the image tag |
| image.tag | string | `""` | Image tag. If empty, uses `global.controlSystem.imageTag` |
| lfaCredentialsKey | string | `"lfa-credentials.ini"` | Name of the key in the namespace secret holding the LFA S3 credentials |
| logger | object | `{"h5py":true,"rotate":"1D","template":"${name}/%Y/%m/%d/VMS-${name}-%Y-%m-%dT%H:%M:%S.hdf","workdir":"/lsst/data"}` | Logger section of the vmslogger configuration file |
| loggers | list | `[]` | List of VMS devices to run a logger for. Each entry needs a `name` (used in resource names) and a `device` (M1M3, M2 or Rotator). |
| nodeSelector | object | `{}` | Node selector for the logger pods |
| resources | object | `{}` | Resources (CPU, memory) for each logger container |
| s3 | object | `{"bucket_name":"","delete":true,"prefix":"VMS","profile":""}` | S3 section of the vmslogger configuration file |
| storage | object | `{"accessMode":"ReadWriteOnce","claimSize":"20Gi","storageClass":"rook-ceph-block"}` | Persistent volume used as a buffer before files are pushed to the LFA |
| tolerations | list | `[]` | Tolerations for the logger pods |
