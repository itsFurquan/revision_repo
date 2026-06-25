resource "azurerm_virtual_network" "vnet-module"{
  name = var.vnet_name
  location = var.vnet_location
  resource_group_name = var.rg_name
  address_space = var.add_space

}

resource "azurerm_subnet" "subnet_moudule"{
  name= var.subnet_name
  resource_group_name = var.rg_name
  virtual_network_name = azurerm_virtual_network.vnet-module.name
  address_prefixes = [var.subnet_add_prefixes]
}