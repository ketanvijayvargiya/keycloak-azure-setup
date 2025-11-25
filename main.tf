terraform {
  required_version = ">= 1.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0"
    }
  }
}

provider "azurerm" {
  features {}
  subscription_id = var.subscription_id
}

# Resource Group
resource "azurerm_resource_group" "keycloak_rg" {
  name     = var.resource_group_name
  location = var.location

  tags = var.tags
}

# PostgreSQL Flexible Server
resource "azurerm_postgresql_flexible_server" "keycloak_db" {
  name                   = var.postgresql_server_name
  resource_group_name    = azurerm_resource_group.keycloak_rg.name
  location              = azurerm_resource_group.keycloak_rg.location
  version               = var.postgresql_version
  administrator_login    = var.postgresql_admin_username
  administrator_password = var.postgresql_admin_password
  storage_mb            = var.postgresql_storage_mb
  sku_name              = var.postgresql_sku_name
  backup_retention_days = 7
  geo_redundant_backup_enabled = false

  lifecycle {
    ignore_changes = [zone, location]
  }

  tags = var.tags
}

# PostgreSQL Database
resource "azurerm_postgresql_flexible_server_database" "keycloak" {
  name      = var.keycloak_db_name
  server_id = azurerm_postgresql_flexible_server.keycloak_db.id
  charset   = "UTF8"
  collation = "en_US.utf8"
}

# PostgreSQL Firewall Rule - Allow Azure Services
resource "azurerm_postgresql_flexible_server_firewall_rule" "allow_azure_services" {
  name             = "AllowAzureServices"
  server_id        = azurerm_postgresql_flexible_server.keycloak_db.id
  start_ip_address = "0.0.0.0"
  end_ip_address   = "0.0.0.0"
}

# App Service Plan
resource "azurerm_service_plan" "keycloak_plan" {
  name                = var.app_service_plan_name
  location            = azurerm_resource_group.keycloak_rg.location
  resource_group_name = azurerm_resource_group.keycloak_rg.name
  os_type             = "Linux"
  sku_name            = var.app_service_sku

  tags = var.tags
}

# Linux Web App for Keycloak
resource "azurerm_linux_web_app" "keycloak" {
  name                = var.keycloak_app_name
  location            = azurerm_resource_group.keycloak_rg.location
  resource_group_name = azurerm_resource_group.keycloak_rg.name
  service_plan_id     = azurerm_service_plan.keycloak_plan.id

  site_config {
    always_on = true

    application_stack {
      docker_image_name   = "keycloak/keycloak:${var.keycloak_version}"
      docker_registry_url = "https://quay.io"
    }

    app_command_line = "start-dev --hostname-strict=false"
  }

  app_settings = {
    "KC_DB"                     = "postgres"
    "KC_DB_URL"                 = "jdbc:postgresql://${azurerm_postgresql_flexible_server.keycloak_db.fqdn}:5432/${azurerm_postgresql_flexible_server_database.keycloak.name}?sslmode=require"
    "KC_DB_USERNAME"            = "${var.postgresql_admin_username}"
    "KC_DB_PASSWORD"            = "${var.postgresql_admin_password}"
    "KC_HOSTNAME"               = "${var.keycloak_app_name}.azurewebsites.net"
    "KC_HOSTNAME_STRICT"        = "false"
    "KC_PROXY"                  = "edge"
    "KC_PROXY_HEADERS"          = "xforwarded"
    "KC_HTTP_ENABLED"           = "true"
    "KEYCLOAK_ADMIN"            = var.keycloak_admin_username
    "KEYCLOAK_ADMIN_PASSWORD"   = var.keycloak_admin_password
    "KC_HEALTH_ENABLED"         = "true"
    "WEBSITES_ENABLE_APP_SERVICE_STORAGE" = "false"
    "WEBSITES_PORT"             = "8080"
    "DOCKER_ENABLE_CI"          = "true"
  }

  logs {
    application_logs {
      file_system_level = "Information"
    }
    http_logs {
      file_system {
        retention_in_days = 7
        retention_in_mb   = 35
      }
    }
  }

  https_only = true

  tags = var.tags
}
