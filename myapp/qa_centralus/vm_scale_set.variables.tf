variable "name" {
  type        = string
  description = "Name of the VM scale set."
}

variable "resource_group_name" {
  type        = string
  description = "Resource group to deploy into."
}

variable "location" {
  type        = string
  description = "Azure region."
}

variable "instance_count" {
  type        = number
  description = "Number of VM instances in the scale set."
  default     = 2
}

variable "vm_sku" {
  type        = string
  description = "VM SKU size."
  default     = "Standard_D2s_v3"
}
