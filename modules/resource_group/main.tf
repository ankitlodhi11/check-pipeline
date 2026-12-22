resource "azurerm_resource_group" "rgtech" {
  for_each = var.rgs

  name     = each.value.name
  location = each.value.location
}
