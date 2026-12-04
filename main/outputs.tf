# IP Publica de la VM
output "public_ip" {
  value = azurerm_public_ip.public_ip_principal.ip_address
}
