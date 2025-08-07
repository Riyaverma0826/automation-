module "rg" {
  source   = "../child/rg/"
  rg       = "rg-riya"
  location = "central india"
}

module "vnet" {
  depends_on = [module.rg]
  source     = "../child/vnet/"
  vnet       = "vnet-riya"
  rg         = "rg-riya"
  location   = "central india"

  address = ["10.0.0.0/16"]
}

module "frontend_subnet" {
  depends_on = [module.vnet]
  source     = "../child/subnet/"
  subnet     = "frontend"
  rg         = "rg-riya"
  vnet       = "vnet-riya"
  address    = ["10.0.1.0/24"]
}

module "backend_subnet" {
  depends_on = [module.vnet]
  source     = "../child/subnet/"
  subnet     = "backend"
  rg         = "rg-riya"
  vnet       = "vnet-riya"
  address    = ["10.0.2.0/24"]
}

# module "public_ip" {
#   depends_on = [module.rg]
#   source = "../child/public_ip"
#   name = "pip-todoapp-frontend"
#   rg = "rg-riya"
#   location = "central india"
#   allocation_method = "Static"
# }

module "server" {
  depends_on = [module.rg]
  source     = "../child/sql_server/"
  sql_server = "server-riya"
  rg         = "rg-riya"
  location   = "central india"
  # version = "12.0"
  user     = "riya"
  password = "verma1234@1234"
}

# module "frontend_vm" {
#   depends_on           = [module.frontend_subnet]
#   source               = "../child/vm/"
#   nic                  = "nic-riya"
#   location             = "central india"
#   rg                   = "rg-riya"
#   ip                   = "ip-riya"
#   vm                   = "frontend-vm-riya"
#   size                 = "Standard_DS1_v2"

#   publisher            = "Canonical"
#   offer                = "0001-com-ubuntu-server-focal"
#   sku                  = "20_04-lts"
#   vnet                 = "vnet-riya"
#   subnet               = "frontend"
#   frontend_ip_name     = "pip-todoapp-frontend"
#   keyvault_name        = "riya-keyvault"
#   username_vm_secret   = "admin-username"
#   password_vm_secret   = "admin-password"
# }

# module "backend_vm" {
#   depends_on           = [module.backend_subnet]
#   source               = "../child/vm/"
#   nic                  = "nic-riya"
#   location             = "central india"
#   rg                   = "rg-riya"
#   ip                   = "ip-riya"
#   vm                   = "backend-vm-riya"
#   subnet               = "backend"
#   vnet                 = "vnet-riya"
#   size                 = "Standard_DS1_v2"
#   publisher            = "Canonical"
#   offer                = "0001-com-ubuntu-server-focal"
#   sku                  = "20_04-lts"
#   frontend_ip_name     = "pip-todoapp-frontend"
#   keyvault_name        = "riya-keyvault"
#   username_vm_secret   = "admin-username"
#   password_vm_secret   = "admin-password"
# }
