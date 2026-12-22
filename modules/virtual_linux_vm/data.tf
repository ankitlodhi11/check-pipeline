data "azurerm_network_interface" "nic" {
  for_each = var.vms

  name                = each.value.nic_name
  resource_group_name = each.value.resource_group_name
}

data "azurerm_key_vault" "kv" {
  for_each = var.vms

  name                = each.value.key_vault_name
  resource_group_name = each.value.key_vault_resource_group_name
}

data "azurerm_key_vault_secret" "vm_password" {
  for_each = var.vms

  name         = each.value.secret_name
  key_vault_id = data.azurerm_key_vault.kv[each.key].id
}
