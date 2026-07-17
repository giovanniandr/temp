variable "name" {
  type        = string
  description = "Name of the storage account."
}

variable "resource_group_name" {
  type        = string
  description = "Resource group to deploy into."
}

variable "location" {
  type        = string
  description = "Azure region."
}

variable "account_tier" {
  type        = string
  description = "Storage account performance tier."
  default     = "Standard"
}

variable "replication_type" {
  type        = string
  description = "Storage account replication strategy."
  default     = "LRS"
}
