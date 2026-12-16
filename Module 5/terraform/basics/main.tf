terraform {
  required_version = ">= 1.5, < 2.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}

provider "azurerm" {
  features {}
  subscription_id = var.subscription_id
}

variable "subscription_id" {
  type = string
}

resource "azurerm_resource_group" "shop" {
  name     = "rg-pro2004-iac"
  location = "westeurope"
  tags = {
    environment = "development"
  }
}

output "resource_group_id" {
  value = azurerm_resource_group.shop.id
}
