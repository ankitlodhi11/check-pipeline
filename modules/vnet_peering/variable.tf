variable "peerings" {
  description = "Map of bidirectional VNet peering definitions."
  type = map(object({
    source_peering_name      = string
    source_vnet_name         = string
    source_resource_group    = string
    remote_peering_name      = string
    remote_vnet_name         = string
    remote_resource_group    = string
    allow_forwarded_traffic  = optional(bool, true)
    allow_gateway_transit    = optional(bool, false)
    use_remote_gateways      = optional(bool, false)
    allow_virtual_net_access = optional(bool, true)
  }))
}
