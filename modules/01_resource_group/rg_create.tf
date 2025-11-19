resource "azurerm_resource_group" "rg_create" {
  for_each = var.rg_create

  name       = each.value.name
  location   = each.value.location
  managed_by = lookup(each.value, "managed_by", null)
  tags       = lookup(each.value, "tags", null)
}
