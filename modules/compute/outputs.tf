output "vm_ids" {
  value = {
    for key, vm in azurerm_linux_virtual_machine.this :
    key => vm.id
  }
}

output "private_ips" {
  value = {
    for key, nic in azurerm_network_interface.this :
    key => nic.private_ip_address
  }
}

output "app_principal_id" {
  value = azurerm_linux_virtual_machine.this["app"].identity[0].principal_id
}