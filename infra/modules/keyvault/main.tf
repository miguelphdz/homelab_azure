resource "azurerm_key_vault" "this" {
  name                       = var.name
  resource_group_name        = var.resource_group_name
  location                   = var.location
  tenant_id                  = var.tenant_id
  sku_name                   = "standard"
  rbac_authorization_enabled = true          # RBAC, no access policies
  purge_protection_enabled   = false         # false in dev to allow destruction
  soft_delete_retention_days = 7             # minimum
  tags                       = var.tags
}

# El usuario que corre Terraform necesita poder escribir secretos
resource "azurerm_role_assignment" "current_user_secrets" {
  scope                = azurerm_key_vault.this.id
  role_definition_name = "Key Vault Secrets Officer"
  principal_id         = var.current_user_object_id
}