module "resource_group" {
  source = "../../modules/resource_group"
  rgs    = var.data_dog
}

module "storage_account" {
  depends_on = [module.resource_group]
  source     = "../../modules/storage_account"
  sts        = var.data_link
}

module "virtual_account" {
  depends_on = [module.resource_group]
  source     = "../../modules/virtural_account"
  vnets      = var.data_vnets
}

module "public_ip" {
  depends_on = [module.resource_group]
  source     = "../../modules/public_ip"
  pips       = var.data_pips
}

module "subnet" {
  depends_on = [module.resource_group, module.virtual_account]
  source     = "../../modules/subnet"
  subnets    = var.data_subnets
}

module "nic" {
  depends_on = [module.resource_group, module.subnet, module.public_ip]
  source     = "../../modules/Virtual_nic_card"
  nics       = var.data_nics
}

module "nsg" {
  depends_on = [module.resource_group, module.nic]
  source     = "../../modules/nsg"
  nsgs       = var.data_nsgs
}

module "key_vault" {
  depends_on = [module.resource_group]
  source     = "../../modules/key_vault"
  kvs        = var.data_kvs
}

module "linux_vm" {
  depends_on = [module.nic, module.nsg, module.key_vault]
  source     = "../../modules/virtual_linux_vm"
  vms        = var.data_vms
}

module "vnet_peering" {
  depends_on = [module.virtual_account]
  source     = "../../modules/vnet_peering"
  peerings   = var.data_peerings
}

module "postgresql" {
  depends_on       = [module.resource_group, module.subnet, module.key_vault, module.vnet_peering]
  source           = "../../modules/postgresql"
  postgres_servers = var.data_postgres
}

# module "application_gateway" {
#   depends_on   = [module.resource_group, module.subnet, module.public_ip, module.nic, module.nsg, module.vnet_peering]
#   source       = "../../modules/application_gateway"
#   app_gateways = var.data_appgws
#   backend_ip_addresses = {
#     appgw1 = [
#       module.nic.nic_private_ips["nic1"],
#       module.nic.nic_private_ips["nic2"]
#     ]
#   }
# }
