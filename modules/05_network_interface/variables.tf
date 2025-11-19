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

