variable "folder_id" {
  type        = string
  description = "Yandex Cloud folder ID"
}

variable "yc_token" {
  type        = string
  description = "Yandex Cloud OAuth token"
  sensitive   = true
}

variable "notification_channels" {
  type        = list(string)
  description = "Monitoring notification channels"
  default     = []
}