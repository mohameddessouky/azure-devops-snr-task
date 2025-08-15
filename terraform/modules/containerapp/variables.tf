variable "name" {
  description = "Name of the Container App"
  type        = string
}

variable "resource_group_name" {
  description = "Resource group name"
  type        = string
}



variable "containerapp_environment_id" {
  description = "Container Apps Environment ID"
  type        = string
}

variable "image" {
  description = "Docker image for the container"
  type        = string
}

variable "cpu" {
  description = "CPU cores (0.25 is optimal for simple Node.js apps)"
  type        = number
  default     = 0.25
}

variable "memory" {
  description = "Memory allocation (0.5Gi is optimal for simple Node.js apps)"
  type        = string
  default     = "0.5Gi"
}

variable "tags" {
  description = "Tags to assign to resources"
  type        = map(string)
  default     = {}
}
variable "registry_server" {
  type = string
}
variable "registry_username" {
  type = string
}
variable "registry_password" {
  sensitive = true
}

variable "ingress_external" {
  description = "Whether ingress is external (public)"
  type        = bool
  default     = true
}

variable "target_port" {
  description = "Target port for the container app ingress"
  type        = number
  default     = 8080
}

variable "ingress_allow_insecure" {
  description = "Whether to allow insecure ingress"
  type        = bool
  default     = false
}