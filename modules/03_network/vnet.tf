output "vnet_subnet_ids" {
  value = {
    for k, vnet in azurerm_virtual_network.vnet_create :
    k => [for s in vnet.subnet : s.id]
  }
}
resource "azurerm_virtual_network" "vnet_create" {
  for_each = var.vnet_create
  
  name = each.value.name
  address_space = each.value.address_space
  resource_group_name = each.value.resource_group_name
  location = each.value.location
  
  dynamic "subnet" {
    for_each = lookup(each.value, "subnet", [])
    content {
      name = subnet.value.name
      address_prefixes = subnet.value.address_prefixes
    }
  }
}

