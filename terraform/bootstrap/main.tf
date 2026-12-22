
terraform {
  required_version = ">= 1.9.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }

  # The first pipeline run uses -backend=false.
  # After creating the storage account, it migrates
  # the local bootstrap state into this backend.
  backend "azurerm" {
  resource_group_name  = "rg-employee-tfstate"
  storage_account_name = "stempdevsecopsstate"
  container_name       = "tfstate"
  key                  = "bootstrap.tfstate"
}
}

provider "azurerm" {
  features {}
}

# 1. Terraform state resource group
resource "azurerm_resource_group" "tfstate" {
  name     = var.resource_group_name
  location = var.location

  tags = {
    project     = "EmployeeManagement-DevSecOps"
    purpose     = "Terraform Remote State"
    environment = "shared"
    managed_by  = "Terraform"
  }
}

# 2. Terraform state storage account
resource "azurerm_storage_account" "tfstate" {
  name                     = var.storage_account_name
  resource_group_name      = azurerm_resource_group.tfstate.name
  location                 = azurerm_resource_group.tfstate.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  account_kind             = "StorageV2"

  https_traffic_only_enabled      = true
  min_tls_version                 = "TLS1_2"
  allow_nested_items_to_be_public = false
  shared_access_key_enabled       = true

  blob_properties {
    versioning_enabled = true

    delete_retention_policy {
      days = 7
    }

    container_delete_retention_policy {
      days = 7
    }
  }

  tags = {
    project   = "EmployeeManagement-DevSecOps"
    purpose   = "Terraform Remote State"
    managed_by = "Terraform"
  }
}

# 3. Private Terraform state container
resource "azurerm_storage_container" "tfstate" {
  name                  = var.container_name
  storage_account_id    = azurerm_storage_account.tfstate.id
  container_access_type = "private"
}