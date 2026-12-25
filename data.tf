data "azurerm_resource_group" "existing" {
  name = var.resource_group_name
}

data "azurerm_key_vault" "existing" {
  name                = "kv-enterprise-vivek-lab"
  resource_group_name = var.resource_group_name
}