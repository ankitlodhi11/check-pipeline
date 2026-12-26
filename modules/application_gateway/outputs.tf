output "appgw_ids" {
  description = "Map of Application Gateway keys to their resource IDs."
  value       = { for k, v in azurerm_application_gateway.appgw : k => v.id }
}

output "appgw_names" {
  description = "Map of Application Gateway keys to their names."
  value       = { for k, v in azurerm_application_gateway.appgw : k => v.name }
}
