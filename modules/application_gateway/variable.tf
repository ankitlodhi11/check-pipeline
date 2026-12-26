variable "app_gateways" {
  description = "Map of Azure Application Gateway configurations."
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

variable "backend_ip_addresses" {
  description = "Map of Application Gateway key to list of backend VM private IP addresses."
  type        = map(list(string))
  default     = {}
}
