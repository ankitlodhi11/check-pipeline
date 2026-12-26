output "vm1_public_ip" {
  description = "Public IP of VM1 (public/jumpbox VM)."
  value       = module.public_ip.public_ip_addresses["pip1"]
}

output "vm1_private_ip" {
  description = "Private IP of VM1."
  value       = module.nic.nic_private_ips["nic1"]
}

output "vm2_private_ip" {
  description = "Private IP of VM2 (no public IP; SSH from VM1 using this IP)."
  value       = module.nic.nic_private_ips["nic2"]
}

output "appgw_public_ip" {
  description = "Public IP of the Application Gateway."
  value       = module.public_ip.public_ip_addresses["appgw_pip"]
}

output "postgres_fqdn" {
  description = "FQDN of the PostgreSQL Flexible Server (resolves to Private Endpoint IP inside VNets)."
  value       = module.postgresql.postgres_fqdns["pg1"]
}

output "postgres_private_endpoint_ip" {
  description = "Private IP assigned to the PostgreSQL Private Endpoint."
  value       = module.postgresql.private_endpoint_ips["pg1"]
}

output "postgres_database_name" {
  description = "Name of the PostgreSQL database."
  value       = module.postgresql.database_names["pg1"]
}
