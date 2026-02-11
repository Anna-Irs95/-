provider "yandex" {
  zone      = "ru-central1-a"
  folder_id = var.folder_id
  token     = var.yc_token
}

provider "kubernetes" {
  host                   = yandex_kubernetes_cluster.main.endpoint
  cluster_ca_certificate = base64decode(yandex_kubernetes_cluster.main.master[0].cluster_ca_certificate)
  token                  = data.yandex_client_config.client.iam_token
}

provider "helm" {
  kubernetes {
    host                   = yandex_kubernetes_cluster.main.endpoint
    cluster_ca_certificate = base64decode(yandex_kubernetes_cluster.main.master[0].cluster_ca_certificate)
    token                  = data.yandex_client_config.client.iam_token
  }
}

data "yandex_client_config" "client" {}