resource "azurerm_virtual_network" "vn" {
    name = var.vnet
  location = var.location
  resource_group_name = var.rg 
  address_space = var.address
}
