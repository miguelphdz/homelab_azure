variable "name" {
  type        = string
  description = "Key Vault name (3-24 alphanumeric and hyphens, globally unique)."
  validation {
    condition     = can(regex("^[a-zA-Z0-9-]{3,24}$", var.name))
    error_message = "Key Vault name must be 3-24 chars, alphanumeric and hyphens."
  }
}

variable "resource_group_name" {
  type        = string
  description = "Resource group where the Key Vault lives."
}

variable "location" {
  type        = string
  description = "Azure region."
}

variable "tenant_id" {
  type        = string
  description = "Entra ID tenant ID."
}

variable "current_user_object_id" {
  type        = string
  description = "Object ID of the principal running Terraform (needs Secrets Officer)."
}

variable "tags" {
  type        = map(string)
  description = "Common tags applied to all resources."
}