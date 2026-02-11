terraform {
  backend "s3" {
    endpoint   = "storage.yandexcloud.net"
    bucket     = "ml-credit-scoring-tfstate"
    region     = "ru-central1"
    key        = "terraform/state"
    
    skip_region_validation      = true
    skip_credentials_validation = true
    skip_metadata_api_check     = true
    force_path_style            = true
  }
}