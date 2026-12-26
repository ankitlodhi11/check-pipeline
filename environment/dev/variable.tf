variable "data_dog" {
  type = map(object({
    name     = string
    location = string
  }))
}

variable "data_link" {
  type = map(object({
    name                     = string
    resource_group_name      = string
    location                 = string
    account_tier             = string
    account_replication_type = string
  }))
}

variable "data_vnets" {
  type = map(object({
    name                = string
    resource_group_name = string
    location            = string
    address_space       = list(string)
  }))
}

variable "data_pips" {
  type = map(object({
    name                = string
    resource_group_name = string
    location            = string
    allocation_method   = string
    sku                 = optional(string, "Standard")
    ip_version          = optional(string, "IPv4")
  }))
}

variable "data_subnets" {
  type = map(object({
    name                              = string
    resource_group_name               = string
    virtual_network_name              = string
    address_prefixes                  = list(string)
    private_endpoint_network_policies = optional(string, "Disabled")
  }))
}

variable "data_nics" {
  type = map(object({
    name                 = string
    location             = string
    resource_group_name  = string
    subnet_name          = string
    virtual_network_name = string
    public_ip_name       = optional(string)
    ip_configuration = object({
      name                          = string
      private_ip_address_allocation = string
    })
  }))
}

variable "data_nsgs" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    nic_name            = string
    security_rules = list(object({
      name                       = string
      priority                   = number
      direction                  = string
      access                     = string
      protocol                   = string
      source_port_range          = string
      destination_port_range     = string
      source_address_prefix      = string
      destination_address_prefix = string
    }))
  }))
}

variable "data_kvs" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    sku_name            = optional(string, "standard")
    secret_name         = string
  }))
}

variable "data_vms" {
  type = map(object({
    name                            = string
    resource_group_name             = string
    location                        = string
    size                            = string
    nic_name                        = string
    admin_username                  = string
    key_vault_name                  = string
    key_vault_resource_group_name   = string
    secret_name                     = string
    disable_password_authentication = optional(bool, false)
    install_nginx                   = optional(bool, true)
    os_disk = object({
      caching              = string
      storage_account_type = string
    })
    source_image_reference = object({
      publisher = string
      offer     = string
      sku       = string
      version   = string
    })
  }))
}

variable "data_peerings" {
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

variable "data_postgres" {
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

variable "data_appgws" {
  type = map(object({
    name                   = string
    resource_group_name    = string
    location               = string
    sku_name               = optional(string, "Standard_v2")
    sku_tier               = optional(string, "Standard_v2")
    capacity               = optional(number, 1)
    subnet_name            = string
    virtual_network_name   = string
    public_ip_name         = string
    frontend_port          = optional(number, 80)
    backend_port           = optional(number, 80)
    protocol               = optional(string, "Http")
    request_timeout        = optional(number, 60)
    cookie_based_affinity  = optional(string, "Disabled")
    health_probe_path      = optional(string, "/")
    health_probe_interval  = optional(number, 30)
    health_probe_timeout   = optional(number, 30)
    health_probe_threshold = optional(number, 3)
  }))
}
