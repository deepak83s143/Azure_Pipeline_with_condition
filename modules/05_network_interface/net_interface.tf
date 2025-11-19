# locals {
#   vnet_subnet_ids = {
#     for vnet_key, vnet in azurerm_virtual_network.vnet_create :
#     vnet_key => [for s in vnet.subnet : s.id]
#   }
# }
# resource "azurerm_network_interface" "net_interface" {
#   for_each = var.net_interface
#   name = each.value.name
#   resource_group_name = each.value.resource_group_name
#   location = each.value.location
#   ip_configuration {
#     name = each.value.ip_config_name
#     subnet_id = local.vnet_subnet_ids[each.value.vnet_key][each.value.subnet_index]
#     private_ip_address_allocation = each.value.private_ip_address_allocation
#     }
# }
data "azurerm_public_ip" "pip_create" {
  name = "mdm-pip1"
  resource_group_name = "deepak-rg"
}

resource "azurerm_network_interface" "net_interface" {
  for_each = var.net_interface

  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location

  ip_configuration {
    name                          = each.value.ip_config_name
    subnet_id                     = var.vnet_subnet_ids[each.value.vnet_key][each.value.subnet_index]
    private_ip_address_allocation = each.value.private_ip_address_allocation
    public_ip_address_id = data.azurerm_public_ip.pip_create.id
  }
}
