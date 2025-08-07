# resource "azurerm_network_interface" "nic" {
#   name                = var.nic
#   location            = var.location
#   resource_group_name = var.rg

#   ip_configuration {
#     public_ip_address_id          = data.azurerm_public_ip.riyu_ip.id
#     name                          = "internal"
#     subnet_id                     = data.azurerm_subnet.subnet.id
#     private_ip_address_allocation = "Dynamic"
#   }
# }

# resource "azurerm_linux_virtual_machine" "vm" {
#   name                = var.vm
#   resource_group_name = var.rg
#   location            = var.location
#   size                = var.size
#   admin_username      = data.azurerm_key_vault_secret.username_vm.value
#   admin_password      = data.azurerm_key_vault_secret.password_vm.value
#   disable_password_authentication = false
#   network_interface_ids = [
#     azurerm_network_interface.nic.id,
#   ]

#   os_disk {
#     caching              = "ReadWrite"
#     storage_account_type = "Standard_LRS"
#   }

#   source_image_reference {
#     publisher = var.publisher
#     offer     = var.offer
#     sku       = var.sku
#     version   = "latest"
#   }
#     custom_data = base64encode(<<-EOF
#     #!/bin/bash
#     apt-get update
#     apt-get install -y nginx
#     systemctl enable nginx
#     systemctl start nginx
#   EOF
#   )

# }
