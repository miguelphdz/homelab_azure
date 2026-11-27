variable "name" {
  type        = string
  description = "Storage account name (3-24 lowercase alphanumeric, globally unique)."
  validation {
    condition     = can(regex("^[a-z0-9]{3,24}$", var.name))
    error_message = "Storage account name must be 3-24 lowercase alphanumeric chars."
  }
}

variable "resource_group_name" {
  type        = string
  description = "Resource group where the storage account lives."
}

variable "location" {
  type        = string
  description = "Azure region."
}

variable "tags" {
  type        = map(string)
  description = "Common tags applied to all resources."
}