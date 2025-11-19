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