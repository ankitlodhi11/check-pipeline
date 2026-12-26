variable "postgres_servers" {
  description = "Map of PostgreSQL Flexible Server definitions with Private Endpoint connectivity."
  type = map(object({
    name                            = string
    resource_group_name             = string
    location                        = string
    version                         = optional(string, "16")
    sku_name                        = optional(string, "B_Standard_B1ms")
    storage_mb                      = optional(number, 32768)
    backup_retention_days           = optional(number, 7)
    administrator_login             = string
    database_name                   = string
    charset                         = optional(string, "UTF8")
    collation                       = optional(string, "en_US.utf8")
    key_vault_name                  = string
    key_vault_resource_group_name   = string
    secret_name                     = string
    private_endpoint_name           = string
    private_service_connection_name = string
    subnet_name                     = string
    virtual_network_name            = string
    private_dns_zone_name           = optional(string, "privatelink.postgres.database.azure.com")
    linked_vnets = list(object({
      link_name           = string
      vnet_name           = string
      resource_group_name = string
    }))
  }))
}
