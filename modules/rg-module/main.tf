resource "azurerm_resource_group" "rg-module"{
  name = var.name_rg
  location = var.location_rg
}