resource "azurerm_virtual_network_peering" "source_to_remote" {
  for_each = var.peerings

  name                         = each.value.source_peering_name
  resource_group_name          = each.value.source_resource_group
  virtual_network_name         = each.value.source_vnet_name
  remote_virtual_network_id    = data.azurerm_virtual_network.remote[each.key].id
  allow_virtual_network_access = each.value.allow_virtual_net_access
  allow_forwarded_traffic      = each.value.allow_forwarded_traffic
  allow_gateway_transit        = each.value.allow_gateway_transit
  use_remote_gateways          = each.value.use_remote_gateways
}

resource "azurerm_virtual_network_peering" "remote_to_source" {
  for_each = var.peerings

  name                         = each.value.remote_peering_name
  resource_group_name          = each.value.remote_resource_group
  virtual_network_name         = each.value.remote_vnet_name
  remote_virtual_network_id    = data.azurerm_virtual_network.source[each.key].id
  allow_virtual_network_access = each.value.allow_virtual_net_access
  allow_forwarded_traffic      = each.value.allow_forwarded_traffic
  allow_gateway_transit        = each.value.allow_gateway_transit
  use_remote_gateways          = each.value.use_remote_gateways
}
