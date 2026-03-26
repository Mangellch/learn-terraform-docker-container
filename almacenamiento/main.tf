terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.65.0"
    }
  }
}

provider "azurerm" {
  features {}
  subscription_id = "97b650b0-a5a1-4361-b9a5-81a4fb2656ea"
}

resource "azurerm_resource_group" "rg" {
  name     = "grupoAlmacenamiento"
  location = "eastus"
}


resource "azurerm_storage_account" "storage_account" {
  name                          = "maridevstorage"
  resource_group_name           = azurerm_resource_group.rg.name
  location                      = azurerm_resource_group.rg.location
  account_tier                  = "Standard"
  account_replication_type      = "GRS"
  public_network_access_enabled = false

  tags = {
    environment = "staging"
  }
}

output "cadena_conexion" {
  value     = azurerm_storage_account.storage_account.primary_connection_string
  sensitive = true
}