variable "rg_create" {
  type = map(object({
    name       = string
    location   = string
    managed_by = optional(string)
    tags       = optional(map(string))
  }))
}

variable "stg-create" {
  type = map(object({
    name                     = string
    resource_group_name      = string
    location                 = string
    account_tier             = string
    account_replication_type = string
  }))
}

variable "vnet_create" {
  type = map(object({
    name = string
    address_space = list(string)
    resource_group_name = string
    location = string
    subnet = optional(list(object({
      name = string
      address_prefixes = list(string)
    })))
  }))
}

variable "pip_mdm" {
  type = map(object({
    pip_name = string
    resource_group_name = string
    location = string
    allocation_method = string
  }))
}

variable "net_interface" {
    type = map(object({
      name = string
      resource_group_name = string
      location = string
      ip_config_name = string
      private_ip_address_allocation = string
      vnet_key = string
      subnet_index = number
    }))
}

variable "vnet_subnet_ids" {
  type = map(list(string))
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