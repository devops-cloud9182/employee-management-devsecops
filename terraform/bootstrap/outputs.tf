
output "resource_group_name" {
  description = "Terraform state resource group"
  value       = azurerm_resource_group.tfstate.name
}

output "storage_account_name" {
  description = "Terraform state storage account"
  value       = azurerm_storage_account.tfstate.name
}

output "storage_account_id" {
  description = "Terraform state storage account resource ID"
  value       = azurerm_storage_account.tfstate.id
}

output "container_name" {
  description = "Terraform state blob container"
  value       = azurerm_storage_container.tfstate.name
}

output "backend_key" {
  description = "Bootstrap Terraform state file"
  value       = "bootstrap.tfstate"
}