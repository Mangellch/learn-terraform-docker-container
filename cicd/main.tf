provider "azurerm" {
  features {}
  subscription_id = "97b650b0-a5a1-4361-b9a5-81a4fb2656ea"
}

resource "azurerm_resource_group" "rg" {
  name     = "cicd_group"
  location = "chilecentral"
}

resource "azurerm_storage_account" "storage" {
  name                     = "continuousdeployment"
  resource_group_name      = azurerm_resource_group.rg.name
  location                 = azurerm_resource_group.rg.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
}

resource "azurerm_storage_container" "container" {
  name                  = "mariangeldev"
  storage_account_name  = azurerm_storage_account.storage.name
  container_access_type = "container"
}