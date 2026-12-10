# Identidad de Azure para que los pods de Django
# puedan autenticarse contra Azure Key Vault mediante OIDC.

data "azurerm_client_config" "current" {}

# Azure Key Vault
resource "azurerm_key_vault" "demo" {
  name                = "kvdemodevopscc98"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  tenant_id           = data.azurerm_client_config.current.tenant_id

  sku_name                   = "standard"
  rbac_authorization_enabled = true

  soft_delete_retention_days = 90
  purge_protection_enabled   = true

  tags = local.common_tags
}

# Managed Identity para la aplicación Django
resource "azurerm_user_assigned_identity" "demo_api" {
  name                = "id-demo-api-workload"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name

  tags = local.common_tags
}

# Federated Identity Credential
# Vincula la identidad con el ServiceAccount de AKS
resource "azurerm_federated_identity_credential" "demo_api" {
  name                      = "fic-demo-api"
  user_assigned_identity_id = azurerm_user_assigned_identity.demo_api.id

  issuer = azurerm_kubernetes_cluster.aks.oidc_issuer_url

  subject = "system:serviceaccount:demo-app:demo-api-sa"

  audience = [
    "api://AzureADTokenExchange"
  ]
}

# Permiso de lectura de secretos en Key Vault
resource "azurerm_role_assignment" "demo_api_keyvault" {
  scope                = azurerm_key_vault.demo.id
  role_definition_name = "Key Vault Secrets User"
  principal_id         = azurerm_user_assigned_identity.demo_api.principal_id

  skip_service_principal_aad_check = true
}