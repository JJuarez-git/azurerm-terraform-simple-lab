# Sufijo aleatorio para que el nombre de la Storage Account sea único en Azure
resource "random_string" "sa_suffix" {
  length  = 6
  upper   = false
  special = false
}

# Backend Resource Group
resource "azurerm_resource_group" "rg_backend" {
  name     = "rg-backend-tarea-2-2"
  location = var.resource_location
}

# Storage Account para Terraform State
resource "azurerm_storage_account" "sa_backend" {
  name                     = "backendtarea22${random_string.sa_suffix.result}"
  resource_group_name      = azurerm_resource_group.rg_backend.name
  location                 = azurerm_resource_group.rg_backend.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
}

# Contenedor de Blob para Terraform State
resource "azurerm_storage_container" "container_backend" {
  name                  = "tfstate"
  storage_account_id    = azurerm_storage_account.sa_backend.id
  container_access_type = "private"
}

data "azurerm_client_config" "cg" {
}

# Asignación de rol para permitir lectura y escritura en el contenedor de blob
resource "azurerm_role_assignment" "ra_backend" {
  scope                = azurerm_storage_account.sa_backend.id
  role_definition_name = "Storage Blob Data Contributor"
  principal_id         = data.azurerm_client_config.cg.object_id
}
