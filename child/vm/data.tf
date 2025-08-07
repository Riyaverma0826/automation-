# data "azurerm_key_vault" "kv" {
#   name                = var.keyvault_name   
#   resource_group_name = var.rg
# }


# data "azurerm_key_vault_secret" "username_vm" {
#   name         = var.username_vm_secret  
#   key_vault_id = data.azurerm_key_vault.kv.id
# }


# data "azurerm_key_vault_secret" "password_vm" {
#   name         = var.password_vm_secret  
#   key_vault_id = data.azurerm_key_vault.kv.id
# }
# data "azurerm_subnet" "subnet" {
#   name                 = var.subnet
#   virtual_network_name = var.vnet
#   resource_group_name  = var.rg
# }

# data "azurerm_public_ip" "riyu_ip" {
#   name                = var.frontend_ip_name
#   resource_group_name = var.rg
# }
