# Identidad administrada para AKS
resource "azurerm_user_assigned_identity" "aks" {
  name                = "id-aks-demo-devops"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name

  tags = local.common_tags
}

# Permitir que la identidad administre la red del cluster
resource "azurerm_role_assignment" "aks_network_contributor" {
  scope                = azurerm_subnet.aks.id
  role_definition_name = "Network Contributor"
  principal_id         = azurerm_user_assigned_identity.aks.principal_id
}

# Cluster AKS
resource "azurerm_kubernetes_cluster" "aks" {
  name                = var.aks_name
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name

  dns_prefix = var.aks_name
  sku_tier   = "Free"

  role_based_access_control_enabled = true
  oidc_issuer_enabled               = true
  workload_identity_enabled         = true

  key_vault_secrets_provider {
    secret_rotation_enabled  = true
    secret_rotation_interval = "2m"
  }

  web_app_routing {
    dns_zone_ids             = []
    default_nginx_controller = "External"
  }

  node_provisioning_profile {
    mode = "Manual"
  }

  default_node_pool {
    name            = "nodepool1"
    node_count      = var.aks_node_count
    vm_size         = var.aks_node_vm_size
    type            = "VirtualMachineScaleSets"
    vnet_subnet_id  = azurerm_subnet.aks.id
    os_disk_size_gb = 30
    upgrade_settings {
      drain_timeout_in_minutes      = 0
      max_surge                     = "10%"
      node_soak_duration_in_minutes = 0
    }
  }

  identity {
    type = "UserAssigned"
    identity_ids = [
      azurerm_user_assigned_identity.aks.id
    ]
  }

  network_profile {
    network_plugin    = "kubenet"
    load_balancer_sku = "standard"
    outbound_type     = "loadBalancer"

    pod_cidr = var.aks_pod_cidr
  }

  depends_on = [
    azurerm_role_assignment.aks_network_contributor
  ]

  tags = local.common_tags
}