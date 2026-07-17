module "storage_account" {
  source  = "app.terraform.io/example-org/storage-account/azurerm"
  version = "~> 1.0"

  name                = module.naming_convention.catalog.storage_account.name
  resource_group_name = var.resource_group_name
  location            = var.location
  account_tier        = var.account_tier
  replication_type    = var.replication_type
}
