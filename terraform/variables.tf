

variable "name" {
  type        = string
  description = "Name for the main resources"
}

variable "location" {
  type    = string
  default = "westeurope"
}

variable "acr_name" {
  type        = string
  description = "Name for the Azure Container Registry"
}

variable "acr_sku" {
  type    = string
  default = "Basic"
  description = "ACR SKU - Basic is sufficient for development/testing, Standard for production"
}

variable "sku" {
  type    = string
  default = "PerGB2018"
}

variable "retention_in_days" {
  type    = number
  default = 30
  description = "Log retention in days - 30 days is sufficient for development, 90+ for production"
}

variable "containerapp_env_name" {
  type        = string
  description = "Name for the Container App Environment"
}

variable "image_name" {
  type    = string
  default = "hello-node-aca"
}

variable "image_tag" {
  type    = string
  default = "v1"
}

variable "cpu" {
  type    = number
  default = 0.25
  description = "CPU cores for the container app (0.25 is sufficient for Hello World)"
}

variable "memory" {
  type    = string
  default = "0.5Gi"
  description = "Memory allocation for the container app (0.5Gi is sufficient for Hello World)"
}

