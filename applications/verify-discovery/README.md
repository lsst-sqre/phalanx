# verify-discovery

Checks linkages against Rubin's SARC guidance and signs those that pass

## Source Code

* <https://github.com/juriclab/sarc-guidance-service>

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| affinity | object | `{}` | Affinity rules for the main pod |
| check.resources | object | See `values.yaml` | Resources of each check's pod. Requests equal limits, so a check gets its CPUs; the checker runs one process per CPU of its limit. |
| check.ttlSecondsAfterFinished | int | `300` | Seconds after which an ended check's Job is deleted (the worker deletes it sooner, when it has read its result) |
| config.admins | string | `""` | GitHub numeric ids (comma-separated) of the users who may see the admin page, an overview of everyone's activity; ids, not logins, which can be renamed and taken (`gh api users/LOGIN --jq .id`) |
| config.checkTimeoutMinutes | int | `120` | Minutes after which a check is stopped and its job ends in error |
| config.dailyUploads | int | `100` | Uploads per user in any 24 hours |
| config.databaseCheck | bool | `true` | Whether checks run Rubin's database check (`--rubin-verify`). The signer's claims follow this and `knownObjects`. |
| config.githubClientId | string | None, must be set | Client id of the GitHub OAuth app users log in with. Its callback is `{global.baseUrl}{ingress.pathPrefix}/auth/callback`. |
| config.keyList | string | None, must be set | The published ades-sign key list (JSON) signed files are verified against; the signer's key must be a current key of it. |
| config.knownObjects | bool | `true` | Whether checks run the known-object check |
| config.maxRunning | int | `1` | Checks run at once. Keep 1 until the checker's cache is safe for more. |
| config.maxUploadMb | int | `50` | Largest upload, in MB |
| config.retentionDays | int | `30` | Days a job's files are kept (the archive is kept for good) |
| config.reviewers | string | `""` | GitHub numeric ids (comma-separated) of the SARC reviewers, who see and decide review requests (the admins review too) |
| config.secretName | string | `"verify-discovery"` | Name of the Secret holding the app's secrets (see `secrets.yaml`). |
| config.signerDailyLinkages | int | `50000` | Linkages the signer signs in any 24 hours, for all users together |
| config.smtpPort | int | `25` | Port of the mail server the worker sends email through (the server, account and addresses are in the Secret; without a server, none is sent) |
| config.smtpStarttls | bool | `false` | Whether to require STARTTLS (with the server's certificate checked) |
| config.sspVetPath | string | `""` | Path of the ssp-vet app on this environment's host (e.g. `/ssp-vet`). If set, the review page offers reviewers an "Upload to ssp-vet" button; their browser posts to it with their own login. Blank means no button. |
| config.useVaultSecret | bool | `false` | Whether to create that Secret from Vault with a VaultSecret. If false, it must be created by hand with the same keys. |
| config.weeklyLinkages | int | `20000` | Signed linkages per user in any 7 days |
| devSource.checkerSubPath | string | `""` | Path within that volume of a clone of lsst-ssp/sarc-guidance, to run the checker from it too (its root, holding `src/` and `.git`); empty for the image's checker. Signatures then name its version as git describes it. |
| devSource.enabled | bool | `false` | Whether to run from the checkout, in every container and check. The web process reloads when a file changes; restart the pod for the worker and signer (checks start fresh each time). |
| devSource.storageClassName | string | None, must be set when enabled | Storage class of the volume holding the checkout. At USDF, `sdf-data-rubin` provisions a hostPath of the whole /sdf/data/rubin filesystem, of which the pods mount only `devSource.subPath`. |
| devSource.subPath | string | None, must be set when enabled | Path of the checkout (its root, holding `src/`) within that volume. Its files must be readable by the pods' `runAsGroup`. |
| global.baseUrl | string | Set by Argo CD | Base URL for the environment |
| global.host | string | Set by Argo CD | Host name for ingress |
| global.vaultSecretsPath | string | Set by Argo CD | Base path for Vault secrets |
| image.pullPolicy | string | `"IfNotPresent"` | Pull policy for the image |
| image.pullSecrets | list | `[]` | Names of image pull secrets in the app's namespace, for a private registry. The image is private, so pulling it requires one. |
| image.repository | string | `"ghcr.io/juriclab/sarc-guidance-service"` | Image of the service (web, worker, signer and each check) |
| image.tag | string | The appVersion of the chart | Tag of the image to use |
| ingress.annotations | object | `{}` | Additional annotations for the ingress rule |
| ingress.pathPrefix | string | `"/verify-discovery"` | URL path prefix the app is served under. The ingress passes it through and the app serves every route under it (`SARC_BASE_PATH`). |
| nodeSelector | object | `{}` | Node selection rules for the main pod |
| persistence.archiveSize | string | `"50Gi"` | Size of `archive`: every signed job, kept for good |
| persistence.cacheSize | string | `"20Gi"` | Size of `cache`: layup's ephemeris data, the MPC catalogue and the known-object snapshots |
| persistence.dataSize | string | `"20Gi"` | Size of `data`: the database, and each job's upload and downloadable files for the retention period |
| persistence.sharedStorageClassName | string | The cluster default | Storage class of the claims the main pod and each check mount (`work`, `cache`), which must be ReadWriteMany |
| persistence.signerLogSize | string | `"1Gi"` | Size of `signer-log`: the signer's log of what it signed |
| persistence.storageClassName | string | The cluster default | Storage class of the claims only the main pod mounts (`data`, `archive`, `signer-log`) |
| persistence.workSize | string | `"50Gi"` | Size of `work`: the working directories of running checks |
| podAnnotations | object | `{}` | Annotations for the main pod |
| podSecurityContext | object | See `values.yaml` | User and group the pods run as (the signer container runs as uid 10002). `fsGroup` is not set: the development volume is a hostPath of existing files that must never be chowned. |
| signerResources | object | See `values.yaml` | Resources of the signer container |
| tolerations | list | `[]` | Tolerations for the main pod |
| webResources | object | See `values.yaml` | Resources of the web container |
| workerResources | object | See `values.yaml` | Resources of the worker container, which only dispatches checks |
