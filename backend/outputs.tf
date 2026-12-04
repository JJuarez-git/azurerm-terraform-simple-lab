# ID de la cuenta de almacenamiento
output "storage_account_id" {
  value = azurerm_storage_account.sa_backend.id
}

# Nombre de la cuenta de almacenamiento
output "storage_account_name" {
  value = azurerm_storage_account.sa_backend.name
}

# Nombre del contenedor de blob
output "container_name" {
  value = azurerm_storage_container.container_backend.name
}