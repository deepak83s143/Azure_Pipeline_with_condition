terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.30.0"
    }
  }
  backend "azurerm" {
    resource_group_name  = "mademi-rg"
    storage_account_name = "mademistg1"
    container_name       = "mdmstatefiles"
    key                  = "assignment1.terraform.tfstate"
  }
}

provider "azurerm" {
  features {}
  subscription_id = "345f5a23-b761-4ede-ab2b-beedb9d58ab1"
}


