resource "azurerm_resource_group" "rg-test-env" {
  name     = "test-env-rg"
  location = "eastus"

}
module "vnet_module" {
  source              = "../../modules/vnet-module"
  vnet_name           = var.vnet_name
  vnet_location       = azurerm_resource_group.rg-test-env.location
  rg_name             = azurerm_resource_group.rg-test-env.name
  add_space           = var.add_space
  subnet_add_prefixes = var.subnet_add_prefixes
  subnet_name         = var.subnet_name
}