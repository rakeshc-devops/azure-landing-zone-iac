module "management_groups" {
  source = "../../modules/management-groups"
}

module "hub_network" {
  source              = "../../modules/hub-network"
  location            = "eastus"
  resource_group_name = "rg-lz-hub-connectivity"
  hub_address_space   = ["10.0.0.0/16"]
}

module "prod_spoke_1" {
  source              = "../../modules/spoke-3tier"
  location            = "eastus"
  resource_group_name = "rg-lz-prod-network"
  vnet_name           = "ProdVnet1"
  address_space       = ["10.30.0.0/16"]
}
