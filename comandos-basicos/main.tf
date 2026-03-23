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


resource "azurerm_resource_group" "rg2" {
  name     = var.rg_nombre
  location = "chilecentral"
}