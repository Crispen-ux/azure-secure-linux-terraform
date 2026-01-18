provider "azurerm" {
  features {}

  subscription_id = "442be255-ec77-4313-a698-47b58372870c"
}

module "resource_group" {
  source   = "../../modules/resource-group"
  name     = "rg-secure-linux-dev"
  location = "eastus"
  tags = {
    environment = "dev"
    project     = "azure-secure-linux"
  }
}

module "network" {
  source              = "../../modules/network"
  resource_group_name = module.resource_group.name
  location            = module.resource_group.location

  vnet_name             = "vnet-secure-linux"
  address_space         = ["10.0.0.0/16"]

  frontend_subnet_name  = "snet-frontend"
  frontend_subnet_prefix = ["10.0.1.0/24"]

  backend_subnet_name   = "snet-backend"
  backend_subnet_prefix = ["10.0.2.0/24"]

  frontend_nsg_name     = "nsg-frontend"
  backend_nsg_name      = "nsg-backend"
}