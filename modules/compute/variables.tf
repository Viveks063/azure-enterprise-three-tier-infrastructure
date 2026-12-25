variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "subnet_ids" {
  type = map(string)
}

variable "admin_username" {
  type = string
}

variable "ssh_public_key" {
  type = string
}

variable "virtual_machines" {
  type = map(object({
    name             = string
    nic_name         = string
    size             = string
    private_ip       = string
    os_disk_name     = string
    managed_identity = bool
  }))
}