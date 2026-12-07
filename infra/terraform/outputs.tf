output "resource_group_name" {
  description = "Resource Group creado"
  value       = azurerm_resource_group.rg.name
}

output "vnet_id" {
  description = "ID de la red virtual"
  value       = azurerm_virtual_network.vnet.id
}

output "aks_name" {
  description = "Nombre del cluster AKS"
  value       = azurerm_kubernetes_cluster.aks.name
}

output "aks_identity_principal_id" {
  description = "Principal ID de la identidad administrada de AKS"
  value       = azurerm_user_assigned_identity.aks.principal_id
}

output "postgres_server_name" {
  description = "Nombre del servidor PostgreSQL"
  value       = azurerm_postgresql_flexible_server.postgres.name
}

output "postgres_fqdn" {
  description = "Endpoint privado de PostgreSQL"
  value       = azurerm_postgresql_flexible_server.postgres.fqdn
}

output "postgres_database_name" {
  description = "Base de datos de la aplicacion"
  value       = azurerm_postgresql_flexible_server_database.database.name
}

output "key_vault_name" {
  description = "Nombre del Azure Key Vault"
  value       = azurerm_key_vault.demo.name
}

output "key_vault_uri" {
  description = "URI del Azure Key Vault"
  value       = azurerm_key_vault.demo.vault_uri
}

output "demo_api_identity_client_id" {
  description = "Client ID de la identidad federada de Django"
  value       = azurerm_user_assigned_identity.demo_api.client_id
}
