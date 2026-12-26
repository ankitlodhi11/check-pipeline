output "public_ip_addresses" {
  description = "Map of public IP keys to their allocated IP addresses."
  value       = { for k, v in azurerm_public_ip.pip : k => v.ip_address }
}

output "public_ip_ids" {
  description = "Map of public IP keys to their resource IDs."
  value       = { for k, v in azurerm_public_ip.pip : k => v.id }
}
