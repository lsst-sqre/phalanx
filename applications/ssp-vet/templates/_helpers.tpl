{{/*
Create chart name and version as used by the chart label.
*/}}
{{- define "ssp-vet.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Common labels
*/}}
{{- define "ssp-vet.labels" -}}
helm.sh/chart: {{ include "ssp-vet.chart" . }}
{{ include "ssp-vet.selectorLabels" . }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{/*
Selector labels
*/}}
{{- define "ssp-vet.selectorLabels" -}}
app.kubernetes.io/name: "ssp-vet"
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{/*
Running from the live checkout: its packages come before the image's.
*/}}
{{- define "ssp-vet.liveEnv" -}}
{{- if .Values.liveSource.subPath }}
- name: "PYTHONPATH"
  value: "/opt/ssp-live/core/src:/opt/ssp-live/cli/src:/opt/ssp-live/api/src:/opt/ssp-live/review/src:/opt/ssp-live/orbit/src:/opt/ssp-live/vet/src:/opt/ssp-live/cutouts/src"
{{- end }}
{{- end }}

{{- define "ssp-vet.liveMount" -}}
{{- if .Values.liveSource.subPath }}
- name: "data"
  mountPath: "/opt/ssp-live"
  subPath: {{ .Values.liveSource.subPath | quote }}
  readOnly: true
{{- end }}
{{- end }}
