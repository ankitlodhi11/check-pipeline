locals {
  vnet_links = merge([
    for pg_key, pg in var.postgres_servers : {
      for vnet in pg.linked_vnets : "${pg_key}-${vnet.link_name}" => {
        pg_key              = pg_key
        link_name           = vnet.link_name
        vnet_name           = vnet.vnet_name
        resource_group_name = vnet.resource_group_name
        dns_rg_name         = pg.resource_group_name
      }
    }
  ]...)
}

data "azurerm_subnet" "pe_subnet" {
  for_each = var.postgres_servers

  name                 = each.value.subnet_name
  virtual_network_name = each.value.virtual_network_name
  resource_group_name  = each.value.resource_group_name
}

data "azurerm_virtual_network" "linked" {
  for_each = local.vnet_links

  name                = each.value.vnet_name
  resource_group_name = each.value.resource_group_name
}

data "azurerm_key_vault" "kv" {
  for_each = var.postgres_servers

  name                = each.value.key_vault_name
  resource_group_name = each.value.key_vault_resource_group_name
}
