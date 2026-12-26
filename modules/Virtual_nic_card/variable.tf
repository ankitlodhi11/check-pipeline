variable "nics" {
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
