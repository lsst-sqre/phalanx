# ssp-vet

![Version: 1.0.0](https://img.shields.io/badge/Version-1.0.0-informational?style=flat-square) ![Type: application](https://img.shields.io/badge/Type-application-informational?style=flat-square) ![AppVersion: 0.1.0](https://img.shields.io/badge/AppVersion-0.1.0-informational?style=flat-square)

Web tool for vetting Solar System THOR linkages by eye

## Source Code

* <https://github.com/mjuric/ssp-vet>

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| affinity | object | `{}` | Affinity rules for the ssp-vet deployment pod |
| batches.inboxSubPath | string | `nil` | Path of the upload inbox within the data volume, mounted read-write at `/batches-inbox`. It must be writable by the pod's `runAsGroup`. Not mounted if unset. |
| batches.subPath | string | `nil` | Path of the ingest worker's data root within the data volume, mounted read only at `/batches`. Not mounted if unset. |
| data.storageClassName | string | None, must be set | Storage class of the volume holding the input data. At USDF, `sdf-data-rubin` provisions a hostPath of the whole /sdf/data/rubin filesystem, of which the pod mounts only `data.subPath`. |
| data.subPath | string | None, must be set | Path of the input data directory within that volume, mounted read only at `/data` (`SSP_VET_ROOT`). Its files must be readable by the pod's `runAsGroup`. |
| devSource.enabled | bool | `false` | Whether to run from the checkout. It is mounted read only from the data volume, its `src/` and `orbit/src/` are put first on `PYTHONPATH`, and both are watched by uvicorn's polling reloader. The liveness probe is dropped in this mode, so a broken save only makes the pod unready until the next good save reloads it. |
| devSource.subPath | string | None, must be set when enabled | Path of the checkout (its root, holding `src/` and `orbit/`) within the data volume (`data.storageClassName`). Update the checkout in place (git pull or fast-forward); replacing the directory itself leaves the pod on the old one until it restarts. |
| env | object | `{}` | Extra environment variables for the app. The image's defaults already match the mounts this chart makes (`SSP_VET_ROOT=/data`, `SSP_VET_VAR=/var/lib/ssp-vet`). |
| global.host | string | Set by Argo CD | Host name for ingress |
| global.vaultSecretsPath | string | Set by Argo CD | Base path for Vault secrets |
| image.pullPolicy | string | `"IfNotPresent"` | Pull policy for the ssp-vet image |
| image.pullSecrets | list | `[]` | Names of image pull secrets in the app's namespace, for a private registry. `ghcr.io/mjuric/ssp-vet` is private, so pulling it requires one. |
| image.repository | string | `"ghcr.io/mjuric/ssp-vet"` | Image to use in the ssp-vet deployment |
| image.tag | string | The appVersion of the chart | Tag of image to use |
| ingress.annotations | object | `{}` | Additional annotations for the ingress rule |
| ingress.pathPrefix | string | `"/ssp-vet"` | URL path prefix the app is served under. The ingress passes it through and the app strips it itself (`SSP_VET_PATH_PREFIX`). |
| ingress.scope | string | `"exec:portal"` | Gafaelfawr scope required to use the app. The reviewer name the app records comes from the `X-Auth-Request-User` header Gafaelfawr sets. |
| nodeSelector | object | `{}` | Node selection rules for the ssp-vet deployment pod |
| persistence.size | string | `"1Gi"` | Size of the state volume |
| persistence.storageClassName | string | The cluster default | Storage class of the state volume |
| podAnnotations | object | `{}` | Annotations for the ssp-vet deployment pod |
| podSecurityContext | object | `{"runAsGroup":1000,"runAsNonRoot":true,"runAsUser":1000}` | Security context for the pod. `runAsGroup` must be able to read the input data. `fsGroup` is not allowed: the data volume is a hostPath of existing files that must never be chowned. |
| resources | object | See `values.yaml` | Resource limits and requests for the ssp-vet deployment pod |
| submitApi.enabled | bool | `false` | Whether to run the `ssp-api` container |
| submitApi.homeSubPath | string | None, must be set when enabled | Path of the API's state directory (`SSP_HOME`) within the data volume, mounted read-write at `/ssp-home` in the `ssp-api` container only |
| submitApi.image.pullPolicy | string | `"IfNotPresent"` | Pull policy for the `ssp-api` image (it shares `image.pullSecrets`) |
| submitApi.image.repository | string | `"ghcr.io/mjuric/ssp-submit"` | Image of the `ssp-api` container |
| submitApi.image.tag | string | None, must be set when enabled | Tag of the `ssp-api` image. Deploy by short SHA, never `latest`. |
| submitApi.polarsMaxThreads | int | `8` | Polars threads (`POLARS_MAX_THREADS`): the container sees every core of the node |
| submitApi.resources | object | See `values.yaml` | Resource limits and requests for the `ssp-api` container |
| submitApi.secretName | string | `"ssp-vet-submit"` | Name of the Secret with `SSP_CH_USER`, `SSP_CH_PASSWORD` and `PGPASSWORD`, each optional (the API warns at startup if one is missing) |
| submitApi.securityContext | object | None, must be set when enabled | Security context of the `ssp-api` container alone. It runs as the owner of `homeSubPath`, so files it makes there have the same owner as the ones the `ssp` command line makes. |
| tolerations | list | `[]` | Tolerations for the ssp-vet deployment pod |

----------------------------------------------
Autogenerated from chart metadata using [helm-docs v1.14.2](https://github.com/norwoodj/helm-docs/releases/v1.14.2)
