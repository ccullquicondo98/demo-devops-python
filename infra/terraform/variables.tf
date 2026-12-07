variable "location" {
  description = "Region de Azure donde se desplegara la infraestructura"
  type        = string
  default     = "eastus2"
}

variable "resource_group_name" {
  description = "Nombre del Resource Group"
  type        = string
  default     = "rg-demo-devops"
}

variable "vnet_address_space" {
  description = "Espacio de direcciones de la red virtual"
  type        = string
  default     = "10.20.0.0/16"
}

variable "aks_name" {
  description = "Nombre del cluster Kubernetes"
  type        = string
  default     = "aks-demo-devops"
}

variable "aks_node_count" {
  description = "Cantidad inicial de nodos AKS"
  type        = number
  default     = 1
}

variable "aks_node_vm_size" {
  description = "SKU de las maquinas virtuales de AKS"
  type        = string
  default     = "Standard_D2ls_v5"
}

variable "aks_pod_cidr" {
  description = "Rango IP para los pods de Kubernetes"
  type        = string
  default     = "10.244.0.0/16"
}

variable "postgres_server_name" {
  description = "Nombre globalmente unico del servidor PostgreSQL"
  type        = string
}

variable "postgres_admin_username" {
  description = "Usuario administrador de PostgreSQL"
  type        = string
  sensitive   = true
}

variable "postgres_admin_password" {
  description = "Contrasena del administrador PostgreSQL"
  type        = string
  sensitive   = true
}

variable "postgres_database_name" {
  description = "Nombre de la base de datos de la aplicacion"
  type        = string
  default     = "demo_db"
}

variable "postgres_version" {
  description = "Version de PostgreSQL"
  type        = string
  default     = "15"
}