
output "resource_group_name" {
  description = "Name of the infrastructure resource group"
  value       = azurerm_resource_group.main.name
}

output "resource_group_location" {
  description = "Azure region hosting the infrastructure"
  value       = azurerm_resource_group.main.location
}

output "virtual_network_name" {
  description = "Name of the AKS virtual network"
  value       = azurerm_virtual_network.main.name
}

output "aks_cluster_name" {
  description = "AKS cluster name"
  value       = azurerm_kubernetes_cluster.main.name
}

output "aks_cluster_id" {
  description = "AKS cluster resource ID"
  value       = azurerm_kubernetes_cluster.main.id
}

output "acr_name" {
  description = "Azure Container Registry name"
  value       = azurerm_container_registry.main.name
}

output "acr_login_server" {
  description = "Azure Container Registry login server"
  value       = azurerm_container_registry.main.login_server
}

output "key_vault_name" {
  description = "Key Vault name"
  value       = azurerm_key_vault.main.name
}