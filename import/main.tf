provider "azurerm" {
  features {}
  subscription_id = "97b650b0-a5a1-4361-b9a5-81a4fb2656ea"
}

import {
  to = azurerm_storage_account.mi_cuenta
  id = "/subscriptions/97b650b0-a5a1-4361-b9a5-81a4fb2656ea/resourceGroups/LogsGroup/providers/Microsoft.Storage/storageAccounts/logsstorageaccount05"
}

resource "azurerm_storage_account" "mi_cuenta" {
  name                     = "logsstorageaccount05"
  resource_group_name      = "LogsGroup"
  location                 = "chilecentral"
  account_tier             = "Standard"
  account_replication_type = "LRS"
}