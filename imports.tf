locals {
  resource_group_id = "/subscriptions/${var.subscription_id}/resourceGroups/${var.resource_group_name}"

  network_resource_id = "${local.resource_group_id}/providers/Microsoft.Network"
  compute_resource_id = "${local.resource_group_id}/providers/Microsoft.Compute"

  production_vnet_id = "${local.network_resource_id}/virtualNetworks/vnet-enterprise-prod-sc"

  import_tiers = toset(["web", "app", "db"])
}

# Virtual Network

import {
  to = module.network.azurerm_virtual_network.this
  id = local.production_vnet_id
}

# Three Subnets

import {
  for_each = local.import_tiers

  to = module.network.azurerm_subnet.this[each.key]
  id = "${local.production_vnet_id}/subnets/snet-${each.key}"
}

# Three Network Security Groups

import {
  for_each = local.import_tiers

  to = module.network.azurerm_network_security_group.this[each.key]
  id = "${local.network_resource_id}/networkSecurityGroups/nsg-prod-${each.key}-sc"
}

# Three Subnet-NSG Associations

import {
  for_each = local.import_tiers

  to = module.network.azurerm_subnet_network_security_group_association.this[each.key]
  id = "${local.production_vnet_id}/subnets/snet-${each.key}"
}

# Three Network Interfaces

import {
  for_each = local.import_tiers

  to = module.compute.azurerm_network_interface.this[each.key]
  id = "${local.network_resource_id}/networkInterfaces/vm-prod-${each.key}-01VMNic"
}

# Three Linux Virtual Machines

import {
  for_each = local.import_tiers

  to = module.compute.azurerm_linux_virtual_machine.this[each.key]
  id = "${local.compute_resource_id}/virtualMachines/vm-prod-${each.key}-01"
}

# Secret-level RBAC Assignment

import {
  to = azurerm_role_assignment.app_db_secret
  id = "${local.resource_group_id}/providers/Microsoft.KeyVault/vaults/kv-enterprise-vivek-lab/secrets/prod-db-password/providers/Microsoft.Authorization/roleAssignments/db112129-d36b-4c80-bce1-473b74e1472d"
}