# Output Grafana NodePort URLs
output "grafana_urls" {
  value       = "http://http://172.104.35.231:32000"
  description = "Access Grafana on all nodes via NodePort"
}

# Output Prometheus datasource URL
output "grafana_datasource_url" {
  value       = grafana_data_source.prometheus.url
  description = "The URL Grafana is configured to use for Prometheus."
}