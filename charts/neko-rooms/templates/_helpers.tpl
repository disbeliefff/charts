{{- define "neko-rooms.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{- define "neko-rooms.fullname" -}}
{{- if .Values.fullnameOverride -}}
{{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" -}}
{{- else -}}
{{- $name := default .Chart.Name .Values.nameOverride -}}
{{- if contains $name .Release.Name -}}
{{- .Release.Name | trunc 63 | trimSuffix "-" -}}
{{- else -}}
{{- printf "%s-%s" .Release.Name $name | trunc 63 | trimSuffix "-" -}}
{{- end -}}
{{- end -}}
{{- end -}}

{{- define "neko-rooms.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{- define "neko-rooms.labels" -}}
helm.sh/chart: {{ include "neko-rooms.chart" . }}
{{ include "neko-rooms.selectorLabels" . }}
{{- if .Chart.AppVersion }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{- end }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end -}}

{{- define "neko-rooms.selectorLabels" -}}
app.kubernetes.io/name: {{ include "neko-rooms.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end -}}

{{- define "neko-rooms.image" -}}
{{- $tag := default .Chart.AppVersion .Values.image.tag -}}
{{- if .Values.image.digest -}}
{{- printf "%s:%s@%s" .Values.image.repository $tag .Values.image.digest -}}
{{- else -}}
{{- printf "%s:%s" .Values.image.repository $tag -}}
{{- end -}}
{{- end -}}

{{- define "neko-rooms.dindImage" -}}
{{- if .Values.dind.image.digest -}}
{{- printf "%s:%s@%s" .Values.dind.image.repository .Values.dind.image.tag .Values.dind.image.digest -}}
{{- else -}}
{{- printf "%s:%s" .Values.dind.image.repository .Values.dind.image.tag -}}
{{- end -}}
{{- end -}}

{{- define "neko-rooms.dockerClaimName" -}}
{{- if .Values.persistence.docker.existingClaim -}}
{{- .Values.persistence.docker.existingClaim -}}
{{- else -}}
{{- printf "%s-docker" (include "neko-rooms.fullname" .) -}}
{{- end -}}
{{- end -}}

{{- define "neko-rooms.dataClaimName" -}}
{{- if .Values.persistence.data.existingClaim -}}
{{- .Values.persistence.data.existingClaim -}}
{{- else -}}
{{- printf "%s-data" (include "neko-rooms.fullname" .) -}}
{{- end -}}
{{- end -}}
