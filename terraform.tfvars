# Terraform variables file
# Update these values as needed

subscription_id          = "<<YOUR_AZURE_SUBSCRIPTION_ID>>"
resource_group_name      = "rg-keycloak-prod"
location                 = "West Europe"
postgresql_server_name   = "psql-keycloak-prod-001"
postgresql_admin_username = "postgresql_admin_username"
postgresql_admin_password = "postgresql_admin_password"
keycloak_app_name        = "keycloak-app-unique-name-001"
keycloak_admin_username  = "admin"
keycloak_admin_password  = "keycloak_admin_password"

tags = {
  Environment = "Production"
  Application = "Keycloak"
  ManagedBy   = "Terraform"
  last-review = "2025-11-25"
}
