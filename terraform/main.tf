# Resource Group
module "rg" {
  source                  = "./modules/resource_group"
  resource_group_name     = var.name
  resource_group_location = var.location
}

# Azure Container Registry
module "acr" {
  source              = "./modules/acr"
  name                = var.acr_name
  resource_group_name = module.rg.name
  location            = module.rg.location
  sku                 = var.acr_sku
}

# Log Analytics Workspace
module "log_analytics" {
  source              = "./modules/log_analytics"
  name                = var.name
  resource_group_name = module.rg.name
  location            = module.rg.location
  sku                 = var.sku
  retention_in_days   = var.retention_in_days
}

# Container App Environment
module "containerapp_env" {
  source                     = "./modules/containerapp_env"
  name                       = var.containerapp_env_name
  resource_group_name        = module.rg.name
  location                   = module.rg.location
  log_analytics_workspace_id = module.log_analytics.workspace_id
  subnet_id                  = null #TBD
}

# Container App
module "containerapp" {
  source                      = "./modules/containerapp"
  name                        = var.name
  resource_group_name         = module.rg.name
  containerapp_environment_id = module.containerapp_env.id
  image                       = "${var.image_name}:${var.image_tag}"
  registry_server             = module.acr.login_server
  registry_username           = module.acr.admin_username
  registry_password           = module.acr.admin_password
  cpu                         = var.cpu
  memory                      = var.memory
}
