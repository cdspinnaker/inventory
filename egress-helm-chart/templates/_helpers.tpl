{{/* Helpers for istio-egress-chart */}}
{{- define "egress.labels" -}}
app.kubernetes.io/name: istio-egress
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/managed-by: {{ .Chart.Name }}
{{- end -}}
