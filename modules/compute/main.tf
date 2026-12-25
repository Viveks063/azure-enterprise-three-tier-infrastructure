resource "azurerm_network_interface" "this" {
  for_each = var.virtual_machines

  name                = each.value.nic_name
  resource_group_name = var.resource_group_name
  location            = var.location

  ip_configuration {
    name                          = "ipconfig${each.value.name}"
    subnet_id                     = var.subnet_ids[each.key]
    private_ip_address_allocation = "Static"
    private_ip_address            = each.value.private_ip
  }

  lifecycle {
    prevent_destroy = true
  }
}

resource "azurerm_linux_virtual_machine" "this" {
  for_each = var.virtual_machines

  name                = each.value.name
  resource_group_name = var.resource_group_name
  location            = var.location
  size                = each.value.size

  admin_username                  = var.admin_username
  disable_password_authentication = true

  network_interface_ids = [
    azurerm_network_interface.this[each.key].id
  ]

  admin_ssh_key {
    username   = var.admin_username
    public_key = var.ssh_public_key
  }

  os_disk {
    name                 = each.value.os_disk_name
    caching              = "ReadWrite"
    storage_account_type = "StandardSSD_LRS"
    disk_size_gb         = 30
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "ubuntu-24_04-lts"
    sku       = "server"
    version   = "latest"
  }

  dynamic "identity" {
    for_each = each.value.managed_identity ? [1] : []

    content {
      type = "SystemAssigned"
    }
  }

  secure_boot_enabled = false
  vtpm_enabled        = false

  lifecycle {
    prevent_destroy = true
  }
}