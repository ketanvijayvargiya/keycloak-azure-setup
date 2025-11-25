output "resource_group_name" {
  description = "Name of the resource group"
  value       = azurerm_resource_group.keycloak_rg.name
}

output "postgresql_server_fqdn" {
  description = "FQDN of the PostgreSQL server"
  value       = azurerm_postgresql_flexible_server.keycloak_db.fqdn
}

output "postgresql_server_name" {
  description = "Name of the PostgreSQL server"
  value       = azurerm_postgresql_flexible_server.keycloak_db.name
}

output "keycloak_database_name" {
  description = "Name of the Keycloak database"
  value       = azurerm_postgresql_flexible_server_database.keycloak.name
}

output "keycloak_app_url" {
  description = "URL of the Keycloak application"
  value       = "https://${azurerm_linux_web_app.keycloak.default_hostname}"
}

output "keycloak_admin_console_url" {
  description = "URL of the Keycloak admin console"
  value       = "https://${azurerm_linux_web_app.keycloak.default_hostname}/admin"
}

output "app_service_plan_name" {
  description = "Name of the App Service Plan"
  value       = azurerm_service_plan.keycloak_plan.name
}
