provider "azurerm" {
  features {}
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
