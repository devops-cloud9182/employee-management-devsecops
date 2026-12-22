terraform {
  backend "azurerm" {
    resource_group_name  = "rg-employee-tfstate"
    storage_account_name = "stempdevsecopsstate"
    container_name       = "tfstate"
    key                  = "employee-management.tfstate"

    
  }
}