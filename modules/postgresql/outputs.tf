output "postgres_fqdns" {
  description = "Map of PostgreSQL server keys to their FQDNs."
  value       = { for k, v in azurerm_postgresql_flexible_server.postgres : k => v.fqdn }
}

output "private_endpoint_ips" {
  description = "Map of PostgreSQL server keys to their Private Endpoint private IP addresses."
  value = {
    for k, v in azurerm_private_endpoint.postgres_pe : k => v.private_service_connection[0].private_ip_address
  }
}

output "database_names" {
  description = "Map of PostgreSQL server keys to their created database names."
  value       = { for k, v in azurerm_postgresql_flexible_server_database.db : k => v.name }
}
