{{/*
Create chart name and version as used by the chart label.
*/}}
{{- define "verify-discovery.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Common labels
*/}}
{{- define "verify-discovery.labels" -}}
helm.sh/chart: {{ include "verify-discovery.chart" . }}
app.kubernetes.io/part-of: "verify-discovery"
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{/*
Selector labels of the main pod (web, worker, signer)
*/}}
{{- define "verify-discovery.selectorLabels" -}}
app.kubernetes.io/name: "verify-discovery"
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{/*
The image
*/}}
{{- define "verify-discovery.image" -}}
"{{ .Values.image.repository }}:{{ .Values.image.tag | default .Chart.AppVersion }}"
{{- end }}

{{/*
Image pull secrets, for a pod spec
*/}}
{{- define "verify-discovery.pullSecrets" -}}
{{- with .Values.image.pullSecrets }}
imagePullSecrets:
  {{- range . }}
  - name: {{ . | quote }}
  {{- end }}
{{- end }}
{{- end }}

{{/*
A container's security context: no privileges, a read-only root filesystem
*/}}
{{- define "verify-discovery.containerSecurity" -}}
allowPrivilegeEscalation: false
capabilities:
  drop:
    - "all"
readOnlyRootFilesystem: true
{{- end }}

{{/*
The settings the worker, the signer and each check share: which checks run
(the signer's claims follow them) and the limits
*/}}
{{- define "verify-discovery.commonEnv" -}}
- name: "SARC_DATABASE_CHECK"
  value: {{ ternary "1" "0" .Values.config.databaseCheck | quote }}
- name: "SARC_KNOWN_OBJECTS"
  value: {{ ternary "1" "0" .Values.config.knownObjects | quote }}
- name: "SARC_MAX_UPLOAD_MB"
  value: {{ .Values.config.maxUploadMb | quote }}
- name: "SARC_WEEKLY_LINKAGES"
  value: {{ .Values.config.weeklyLinkages | quote }}
- name: "SARC_DAILY_UPLOADS"
  value: {{ .Values.config.dailyUploads | quote }}
- name: "SARC_RETENTION_DAYS"
  value: {{ .Values.config.retentionDays | quote }}
{{- if .Values.devSource.enabled }}
{{- if .Values.devSource.checkerSubPath }}
- name: "PYTHONPATH"
  value: "/opt/sarc-service/src:/opt/rubin-sarc-check/src"
# The checker states its version from git; its clone belongs to someone else.
- name: "GIT_CONFIG_COUNT"
  value: "1"
- name: "GIT_CONFIG_KEY_0"
  value: "safe.directory"
- name: "GIT_CONFIG_VALUE_0"
  value: "/opt/rubin-sarc-check"
{{- else }}
- name: "PYTHONPATH"
  value: "/opt/sarc-service/src"
{{- end }}
{{- end }}
{{- end }}

{{/*
The source checkout, mounted over the image's code in development
*/}}
{{- define "verify-discovery.devSourceMount" -}}
{{- if .Values.devSource.enabled }}
- name: "dev-source"
  mountPath: "/opt/sarc-service"
  subPath: {{ required "devSource.subPath must be set when devSource.enabled" .Values.devSource.subPath | quote }}
  readOnly: true
{{- with .Values.devSource.checkerSubPath }}
- name: "dev-source"
  mountPath: "/opt/rubin-sarc-check"
  subPath: {{ . | quote }}
  readOnly: true
{{- end }}
{{- end }}
{{- end }}

{{- define "verify-discovery.devSourceVolume" -}}
{{- if .Values.devSource.enabled }}
- name: "dev-source"
  persistentVolumeClaim:
    claimName: "verify-discovery-dev-source"
    readOnly: true
{{- end }}
{{- end }}
