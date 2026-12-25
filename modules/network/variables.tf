variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "vnet_name" {
  type = string
}

variable "address_space" {
  type = list(string)
}

variable "subnets" {
  type = map(object({
    name              = string
    address_prefixes  = list(string)
    service_endpoints = list(string)
    nsg_name          = string

    rules = list(object({
      name                    = string
      priority                = number
      access                  = string
      protocol                = string
      source                  = string
      destination             = string
      destination_port_range  = optional(string)
      destination_port_ranges = optional(list(string))
    }))
  }))
}