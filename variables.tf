variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
  default     = "rg-keycloak"
}

variable "subscription_id" {
  description = "Azure subscription ID"
  type        = string
}

variable "location" {
  description = "Azure region for resources"
  type        = string
  default     = "East US"
}

variable "postgresql_server_name" {
  description = "Name of the PostgreSQL server"
  type        = string
  default     = "psql-keycloak-server"
}

variable "postgresql_version" {
  description = "PostgreSQL version"
  type        = string
  default     = "15"
}

variable "postgresql_admin_username" {
  description = "PostgreSQL administrator username"
  type        = string
  default     = "keycloakadmin"
  sensitive   = true
}

variable "postgresql_admin_password" {
  description = "PostgreSQL administrator password"
  type        = string
  sensitive   = true
}

variable "postgresql_storage_mb" {
  description = "Storage size in MB for PostgreSQL"
  type        = number
  default     = 32768
}

variable "postgresql_sku_name" {
  description = "SKU name for PostgreSQL server"
  type        = string
  default     = "B_Standard_B1ms"
}

variable "keycloak_db_name" {
  description = "Name of the Keycloak database"
  type        = string
  default     = "keycloak"
}

variable "app_service_plan_name" {
  description = "Name of the App Service Plan"
  type        = string
  default     = "asp-keycloak"
}

variable "app_service_sku" {
  description = "SKU for App Service Plan"
  type        = string
  default     = "B2"
}

variable "keycloak_app_name" {
  description = "Name of the Keycloak web app (must be globally unique)"
  type        = string
}

variable "keycloak_version" {
  description = "Keycloak Docker image version"
  type        = string
  default     = "latest"
}

variable "keycloak_admin_username" {
  description = "Keycloak admin username"
  type        = string
  default     = "admin"
  sensitive   = true
}

variable "keycloak_admin_password" {
  description = "Keycloak admin password"
  type        = string
  sensitive   = true
}

variable "tags" {
  description = "Tags to apply to resources"
  type        = map(string)
  default = {
    Environment = "Development"
    Application = "Keycloak"
    ManagedBy   = "Terraform"
  }
}
