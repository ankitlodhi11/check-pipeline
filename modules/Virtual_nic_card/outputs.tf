output "nic_private_ips" {
  description = "Map of NIC keys to their assigned private IP addresses."
  value       = { for k, v in azurerm_network_interface.nic : k => v.private_ip_address }
}

output "nic_ids" {
  description = "Map of NIC keys to their resource IDs."
  value       = { for k, v in azurerm_network_interface.nic : k => v.id }
}
