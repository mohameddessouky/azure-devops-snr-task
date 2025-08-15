resource "azurerm_container_app" "this" {
  name                         = var.name
  resource_group_name          = var.resource_group_name
  container_app_environment_id = var.containerapp_environment_id
  revision_mode                = "Single"

  secret {
    name  = "acr-password"
    value = var.registry_password
  }

  secret {
    name  = "app-secret"
    value = "my-secret-value"
  }

  ingress {
    external_enabled = var.ingress_external
    target_port      = var.target_port

    traffic_weight {
      latest_revision = true
      percentage      = 100
    }
  }

  template {
    container {
      name   = var.name
      image  = var.image
      cpu    = var.cpu
      memory = var.memory
      env {
        name  = "APP_SECRET"
        secret_name = "app-secret"
      }
    }
  }

  registry {
    server   = var.registry_server
    username = var.registry_username
    password_secret_name = "acr-password"
  }

  tags = var.tags
}
