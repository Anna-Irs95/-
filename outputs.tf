output "kubeconfig" {
  value = <<-EOT
    apiVersion: v1
    clusters:
    - cluster:
        certificate-authority-data: ${module.kubernetes.cluster_ca_certificate}
        server: ${module.kubernetes.cluster_endpoint}
      name: yc-${module.kubernetes.cluster_id}
    contexts:
    - context:
        cluster: yc-${module.kubernetes.cluster_id}
        user: yc-${module.kubernetes.cluster_id}
      name: yc-${module.kubernetes.cluster_id}
    current-context: yc-${module.kubernetes.cluster_id}
    kind: Config
    preferences: {}
    users:
    - name: yc-${module.kubernetes.cluster_id}
      user:
        token: ${data.yandex_client_config.client.iam_token}
  EOT
  sensitive = true
}

output "postgresql_connection" {
  value = module.storage.postgresql_cluster
  description = "PostgreSQL connection details"
}

output "redis_connection" {
  value = module.storage.redis_cluster
  description = "Redis connection details"
  sensitive = true
}

output "storage_buckets" {
  value = module.storage.buckets
  description = "Object Storage buckets"
}

output "dashboard_url" {
  value = "https://console.cloud.yandex.ru/folders/${var.folder_id}/monitoring/dashboards/${module.monitoring.dashboard_id}"
  description = "Monitoring dashboard URL"
}