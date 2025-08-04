terraform {
  backend "azurerm" {
    resource_group_name  = "n01643734-automation-rg"
    storage_account_name = "tfstaten01643734v2975514"
    container_name       = "tfstate"
    key                  = "terraform.tfstate"
  }
}
