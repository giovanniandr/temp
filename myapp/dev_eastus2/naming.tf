module "naming_convention" {
  source = "git::https://github.com/giovanniandr/naming-convention-module.git?ref=main"

  name           = var.name
  environment    = var.global.tags.environment
  location_short = var.location_short
}
