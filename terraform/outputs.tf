output "containerapp_fqdn" {
  value = module.containerapp.fqdn
}
output "log_analytics_workspace_id" {
  value = module.log_analytics.workspace_id
}
output "acr_login_server" { value = module.acr.login_server }