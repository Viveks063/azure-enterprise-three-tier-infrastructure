module "network" {
  source = "./modules/network"

  resource_group_name = data.azurerm_resource_group.existing.name
  location            = var.location
  vnet_name           = "vnet-enterprise-prod-sc"
  address_space       = ["10.20.0.0/16"]

  subnets = {
    web = {
      name              = "snet-web"
      address_prefixes  = ["10.20.0.0/24"]
      service_endpoints = []
      nsg_name          = "nsg-prod-web-sc"

      rules = [
        {
          name                    = "Allow-Public-Web-Traffic"
          priority                = 100
          access                  = "Allow"
          protocol                = "Tcp"
          source                  = "Internet"
          destination             = "10.20.0.0/24"
          destination_port_ranges = ["80", "443"]
        },
        {
          name                   = "Deny-Other-VNet-Inbound"
          priority               = 200
          access                 = "Deny"
          protocol               = "*"
          source                 = "VirtualNetwork"
          destination            = "10.20.0.0/24"
          destination_port_range = "*"
        }
      ]
    }

    app = {
      name              = "snet-app"
      address_prefixes  = ["10.20.1.0/24"]
      service_endpoints = ["Microsoft.KeyVault"]
      nsg_name          = "nsg-prod-app-sc"

      rules = [
        {
          name                   = "Allow-Web-To-App"
          priority               = 100
          access                 = "Allow"
          protocol               = "Tcp"
          source                 = "10.20.0.0/24"
          destination            = "10.20.1.0/24"
          destination_port_range = "8080"
        },
        {
          name                   = "Deny-Other-VNet-Inbound"
          priority               = 200
          access                 = "Deny"
          protocol               = "*"
          source                 = "VirtualNetwork"
          destination            = "10.20.1.0/24"
          destination_port_range = "*"
        }
      ]
    }

    db = {
      name              = "snet-db"
      address_prefixes  = ["10.20.2.0/24"]
      service_endpoints = []
      nsg_name          = "nsg-prod-db-sc"

      rules = [
        {
          name                   = "Allow-App-To-DB"
          priority               = 100
          access                 = "Allow"
          protocol               = "Tcp"
          source                 = "10.20.1.0/24"
          destination            = "10.20.2.0/24"
          destination_port_range = "5432"
        },
        {
          name                   = "Deny-Other-Inbound"
          priority               = 200
          access                 = "Deny"
          protocol               = "*"
          source                 = "*"
          destination            = "10.20.2.0/24"
          destination_port_range = "*"
        }
      ]
    }
  }
}

module "compute" {
  source = "./modules/compute"

  resource_group_name = data.azurerm_resource_group.existing.name
  location            = var.location
  subnet_ids          = module.network.subnet_ids

  admin_username = "azureuser"
  ssh_public_key = trimspace(file(pathexpand("~/.ssh/id_rsa.pub")))

  virtual_machines = {
    web = {
      name             = "vm-prod-web-01"
      nic_name         = "vm-prod-web-01VMNic"
      size             = "Standard_B1s"
      private_ip       = "10.20.0.4"
      os_disk_name     = "vm-prod-web-01_OsDisk_1_782f0857505d4525adb641aff74ff042"
      managed_identity = false
    }

    app = {
      name             = "vm-prod-app-01"
      nic_name         = "vm-prod-app-01VMNic"
      size             = "Standard_B1ms"
      private_ip       = "10.20.1.4"
      os_disk_name     = "vm-prod-app-01_OsDisk_1_6a71dd67065143b58d3163a33801f096"
      managed_identity = true
    }

    db = {
      name             = "vm-prod-db-01"
      nic_name         = "vm-prod-db-01VMNic"
      size             = "Standard_B1ms"
      private_ip       = "10.20.2.4"
      os_disk_name     = "vm-prod-db-01_OsDisk_1_0e0062bc85f748c5ae1cf6ce732daaec"
      managed_identity = false
    }
  }
}

resource "azurerm_role_assignment" "app_db_secret" {
  scope = "${data.azurerm_key_vault.existing.id}/secrets/prod-db-password"

  role_definition_name = "Key Vault Secrets User"
  principal_id         = module.compute.app_principal_id

  lifecycle {
    prevent_destroy = true
  }
}