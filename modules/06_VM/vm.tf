data "azurerm_key_vault" "mademi-kv" {
  name = "mademi-kv"
  resource_group_name = "mademi-rg"
}
data "azurerm_key_vault_secret" "username" {
    name = "user-name"
    key_vault_id = data.azurerm_key_vault.mademi-kv.id
}
data "azurerm_key_vault_secret" "password" {
  name = "user-pass"
  key_vault_id = data.azurerm_key_vault.mademi-kv.id
}
data "azurerm_network_interface" "net_interface" {
  name = "net_interface1"
  resource_group_name = "deepak-rg"
}

resource "azurerm_linux_virtual_machine" "VM_Create" {
  for_each = var.vm_create
  name = each.value.name
  resource_group_name = each.value.resource_group_name
  location = each.value.location
  network_interface_ids = [ data.azurerm_network_interface.net_interface.id ]
  size = each.value.size    #Standard_D2a_v4
  admin_username = data.azurerm_key_vault_secret.username.value
  admin_password = data.azurerm_key_vault_secret.password.value
  
  os_disk {
    storage_account_type = each.value.storage_account_type #"Standard_LRS"
    caching = each.value.caching # "ReadWrite"
  }
  disable_password_authentication = each.value.disable_password_authentication  #false
  source_image_reference {
    publisher = each.value.publisher  #"canonical"
    offer = each.value.offer  #"0001-com-ubuntu-server-jammy"
    sku = each.value.sku  #"22_04-lts"
    version = each.value.version  #"latest"
  }
  custom_data = base64encode(<<-EOF
  #!/bin/bash
  apt update && apt install -y nginx
  rm -rf /var/www/html/*
  echo "<h1>Welcome to DevOps Insider<h1>" > /var/www/html/index.html
  systemctl restart nginx && systemctl enable nginx
  EOF
  )
}

variable "vm_create" {
  type = map(object({
    name = string
    resource_group_name = string
    location = string
    size = string   #Standard_D2a_v4
    storage_account_type = string #"Standard_LRS"
    caching = string # "ReadWrite"
    disable_password_authentication = bool  #false
    publisher = string  #"canonical"
    offer = string  #"0001-com-ubuntu-server-jammy"
    sku = string  #"22_04-lts"
    version = string  #"latest"
  }))
}