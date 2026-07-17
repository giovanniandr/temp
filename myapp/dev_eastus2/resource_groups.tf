variable "resource_groups" {
  type = map(object({
    name     = string
    location = string
    tags     = map(string)
  }))
  description = "Resource groups to create in this workspace, keyed by logical name."
}

variable "global" {
  type        = any
  description = "Global values (location, tags) shared across all resources in this workspace."
}

resource "azurerm_resource_group" "this" {
  for_each = var.resource_groups

  name     = each.value.name
  location = each.value.location
  tags     = each.value.tags
}
