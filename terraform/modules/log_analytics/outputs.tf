output "workspace_id" {
  value = azurerm_log_analytics_workspace.this.id
}
output "primary_shared_key" {
  value     = azurerm_log_analytics_workspace.this.primary_shared_key
  sensitive = true
}

## if azure storage were used here to store the historic data , i belive SAS can be used also for more security to store the logs in blobs