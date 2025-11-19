module "rg_create" {
  source    = "../modules/01_resource_group"
  rg_create = var.rg_create
}

module "stg_create" {
  depends_on = [module.rg_create]
  source     = "../modules/02_storage_account"
  stg-create = var.stg-create
}

module "vnet_create" {
  depends_on = [ module.stg_create ]
  source = "../modules/03_network"
  vnet_create = var.vnet_create
}

module "pip_create" {
  depends_on = [ module.vnet_create ]
  source = "../modules/04_PIP"
  pip_mdm = var.pip_mdm
}

module "net-interface_create" {
  depends_on = [ module.pip_create ]
  source = "../modules/05_network_interface"
  net_interface = var.net_interface
  vnet_subnet_ids = module.vnet_create.vnet_subnet_ids
 }

module "vm_create" {
  depends_on = [ module.net-interface_create ]
  source = "../modules/06_VM"
  vm_create = var.vm_create
}

