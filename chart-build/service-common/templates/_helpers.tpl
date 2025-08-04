{{/*Global Variables*/}}
{{- define "service.name" -}}
{{- default .Release.Name .Values.global.fullnameOverride | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{- define "service.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "-" | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{- define "service.matchLables" -}}
lulu.acema/app: {{ include "service.name" . }}
{{- end -}}

{{- define "service.common.Labels"  -}}
{{ include "service.matchLables" . }}
lulu.acema/chart: {{ include "service.chart" . }}
{{- end -}}

{{- define "ingress.annotation.default" -}}
{"type":"forward","forwardConfig":{"targetGroups":[{"serviceName":"{{ include "service.name" . }}-service","servicePort":80,"weight":100}]}}
{{- end -}}

{{- define "service.destination" -}}
{{ include "service.name" . }}-service.{{ .Values.global.namespace }}.svc.cluster.local
{{- end -}}

{{- define "service.externalSecretName" -}}
{{ include "service.name" . }}-external-secret
{{- end -}}