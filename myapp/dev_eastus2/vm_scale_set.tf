module "vm_scale_set" {
  source  = "app.terraform.io/example-org/vm-scale-set/azurerm"
  version = "~> 1.0"

  name                  = module.naming_convention.catalog.linux_virtual_machine_scale_set.name
  resource_group_name   = var.resource_group_name
  location              = var.location
  instance_count        = var.instance_count
  vm_sku                = var.vm_sku
  admin_username        = var.admin_username
  admin_ssh_public_key  = var.admin_ssh_public_key
  subnet_id             = var.subnet_id
}
