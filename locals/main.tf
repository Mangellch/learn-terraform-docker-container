provider "azurerm" {
  features {}
  subscription_id = "97b650b0-a5a1-4361-b9a5-81a4fb2656ea"
}

variable "rg_nombre" {
  type        = string
}

locals {
  group_name = "maiangel${var.rg_nombre}"
}

resource "azurerm_resource_group" "rg" {
  name     = local.group_name
  location = "chilecentral"
}
