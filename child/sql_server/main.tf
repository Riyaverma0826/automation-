resource "azurerm_mssql_server" "server" {
  name                         = var.sql_server
  resource_group_name          = var.rg
  location                     = var.location
  version                      = "12.0"
  administrator_login          = var.user
  administrator_login_password = var.password
}
