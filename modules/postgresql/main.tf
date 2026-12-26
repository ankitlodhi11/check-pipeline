resource "random_password" "postgres_password" {
  for_each = var.postgres_servers

  length           = 16
  special          = true
  override_special = "!#%*()-_=+:?"
  min_lower        = 2
  min_upper        = 2
  min_numeric      = 2
  min_special      = 2
}

resource "azurerm_key_vault_secret" "postgres_password" {
  for_each = var.postgres_servers

  name         = each.value.secret_name
  value        = random_password.postgres_password[each.key].result
  key_vault_id = data.azurerm_key_vault.kv[each.key].id
}

resource "azurerm_postgresql_flexible_server" "postgres" {
  for_each = var.postgres_servers

  name                          = each.value.name
  resource_group_name           = each.value.resource_group_name
  location                      = each.value.location
  version                       = each.value.version
  sku_name                      = each.value.sku_name
  storage_mb                    = each.value.storage_mb
  backup_retention_days         = each.value.backup_retention_days
  administrator_login           = each.value.administrator_login
  administrator_password        = random_password.postgres_password[each.key].result
  public_network_access_enabled = false

  authentication {
    password_auth_enabled = true
  }

  lifecycle {
    ignore_changes = [zone]
  }
}

resource "azurerm_postgresql_flexible_server_database" "db" {
  for_each = var.postgres_servers

  name      = each.value.database_name
  server_id = azurerm_postgresql_flexible_server.postgres[each.key].id
  charset   = each.value.charset
  collation = each.value.collation
}

resource "azurerm_private_dns_zone" "postgres_dns" {
  for_each = var.postgres_servers

  name                = each.value.private_dns_zone_name
  resource_group_name = each.value.resource_group_name
}

resource "azurerm_private_dns_zone_virtual_network_link" "vnet_link" {
  for_each = local.vnet_links

  name                  = each.value.link_name
  resource_group_name   = each.value.dns_rg_name
  private_dns_zone_name = azurerm_private_dns_zone.postgres_dns[each.value.pg_key].name
  virtual_network_id    = data.azurerm_virtual_network.linked[each.key].id
}

resource "azurerm_private_endpoint" "postgres_pe" {
  for_each = var.postgres_servers

  name                = each.value.private_endpoint_name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  subnet_id           = data.azurerm_subnet.pe_subnet[each.key].id

  private_service_connection {
    name                           = each.value.private_service_connection_name
    private_connection_resource_id = azurerm_postgresql_flexible_server.postgres[each.key].id
    is_manual_connection           = false
    subresource_names              = ["postgresqlServer"]
  }

  private_dns_zone_group {
    name                 = "${each.value.private_endpoint_name}-dns-group"
    private_dns_zone_ids = [azurerm_private_dns_zone.postgres_dns[each.key].id]
  }

  depends_on = [
    azurerm_private_dns_zone_virtual_network_link.vnet_link
  ]
}
