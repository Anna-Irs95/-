module "vpc" {
  source = "../../modules/vpc"

  project_name = "ml-credit-scoring-dev"
  zones        = ["ru-central1-a"]
  
  labels = {
    environment = "dev"
    project     = "credit-scoring"
    managed-by  = "terraform"
  }
}

module "storage" {
  source = "../../modules/storage"

  project_name = "ml-credit-scoring-dev"
  folder_id    = var.folder_id
  network_id   = module.vpc.network_id
  subnet_ids   = values(module.vpc.subnet_ids)
  zones        = module.vpc.zones

  create_postgresql = true
  postgresql_preset = "s2.micro"
  
  create_redis = true
  redis_preset = "hm2.nano"

  labels = {
    environment = "dev"
    project     = "credit-scoring"
    managed-by  = "terraform"
  }
}

module "kubernetes" {
  source = "../../modules/kubernetes"

  project_name        = "ml-credit-scoring-dev"
  folder_id           = var.folder_id
  network_id          = module.vpc.network_id
  subnet_ids          = values(module.vpc.subnet_ids)
  security_group_ids  = [module.vpc.security_group_ids.k8s]
  zones               = module.vpc.zones

  k8s_version       = "1.27"
  cpu_node_count    = 2
  cpu_node_cores    = 4
  cpu_node_memory   = 8
  cpu_node_disk_size = 100

  gpu_enabled       = false
  spot_enabled      = false
  preemptible_nodes = true

  labels = {
    environment = "dev"
    project     = "credit-scoring"
    managed-by  = "terraform"
  }
}

module "monitoring" {
  source = "../../modules/monitoring"

  project_name = "ml-credit-scoring-dev"
  
  labels = {
    environment = "dev"
    project     = "credit-scoring"
    managed-by  = "terraform"
  }
}