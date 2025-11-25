# Terraform variables file
# Update these values as needed

subscription_id          = "<<YOUR_AZURE_SUBSCRIPTION_ID>>"
resource_group_name      = "rg-keycloak-prod"
location                 = "West Europe"
postgresql_server_name   = "psql-keycloak-prod-001"
postgresql_admin_username = "keycloakadmin"
postgresql_admin_password = "P@ssw0rd123!SecureDB"
keycloak_app_name        = "keycloak-app-unique-name-001"
keycloak_admin_username  = "admin"
keycloak_admin_password  = "Keycloak@Admin123!"

tags = {
  Environment = "Production"
  Application = "Keycloak"
  ManagedBy   = "Terraform"
  last-review = "2025-11-25"
}
