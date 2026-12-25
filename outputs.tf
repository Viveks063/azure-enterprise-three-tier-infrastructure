output "production_vnet_id" {
  value = module.network.vnet_id
}

output "production_subnet_ids" {
  value = module.network.subnet_ids
}

output "production_vm_ids" {
  value = module.compute.vm_ids
}

output "production_private_ips" {
  value = module.compute.private_ips
}

output "app_managed_identity" {
  value = module.compute.app_principal_id
}