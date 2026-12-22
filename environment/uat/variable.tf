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
    name                 = string
    resource_group_name  = string
    virtual_network_name = string
    address_prefixes     = list(string)
  }))
}

variable "data_nics" {
  type = map(object({
    name                 = string
    location             = string
    resource_group_name  = string
    subnet_name          = string
    virtual_network_name = string
    public_ip_name       = string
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
