data "azurerm_virtual_network" "source" {
  for_each = var.peerings

  name                = each.value.source_vnet_name
  resource_group_name = each.value.source_resource_group
}

data "azurerm_virtual_network" "remote" {
  for_each = var.peerings

  name                = each.value.remote_vnet_name
  resource_group_name = each.value.remote_resource_group
}
