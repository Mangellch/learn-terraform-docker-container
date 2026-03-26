terraform {
  backend "azurerm" {
    storage_account_name = "estadosterraformmari"
    container_name       = "states"
    key                  = "estados.tfstate"
  }
}