terraform {
  required_version = ">= 1.6.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.90"
    }
  }
}

variable "root_group_name" {
  type    = string
  default = "HumanaMG"
}

resource "azurerm_management_group" "humana_mg" {
  display_name = var.root_group_name
}

resource "azurerm_management_group" "platform_mg" {
  display_name               = "PlatformMG"
  parent_management_group_id = azurerm_management_group.humana_mg.id
}

resource "azurerm_management_group" "landing_zone_mg" {
  display_name               = "LandingZoneMG"
  parent_management_group_id = azurerm_management_group.humana_mg.id
}

resource "azurerm_management_group" "platform_children" {
  for_each                   = toset(["Identity", "Management", "Connectivity"])
  display_name               = each.key
  parent_management_group_id = azurerm_management_group.platform_mg.id
}

resource "azurerm_management_group" "nonprod_mg" {
  display_name               = "NonProd"
  parent_management_group_id = azurerm_management_group.landing_zone_mg.id
}

resource "azurerm_management_group" "prod_mg" {
  display_name               = "Prod"
  parent_management_group_id = azurerm_management_group.landing_zone_mg.id
}
