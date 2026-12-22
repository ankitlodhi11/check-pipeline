variable "vms" {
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
