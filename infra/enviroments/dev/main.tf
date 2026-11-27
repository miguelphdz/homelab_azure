locals {
  workload = "portafolio"
  env      = "dev"
  region   = "mexicocentral"
  instance = "002"

  #common suffix for most resources
  suffix = "${local.workload}-${local.env}-${local.region}-${local.instance}"

  #specific names with restrictions
  rg_name  = "rg-${local.suffix}"
  kv_name  = "kv-${local.workload}-${local.env}-${local.instance}"
  app_name = "app-${local.suffix}"
  sql_name = "sql-${local.suffix}"
  asp_name = "asp-${local.suffix}"

  #storage: only lowercase/numbers <=24
  st_name = "st${local.workload}${local.env}${local.instance}" #stportafoliodev001

    common_tags = {
        project     = "azure-portfolio"
        environment = local.env
        owner       = "miguelhernandez353@outlook.com"
        managed_by  = "terraform"
    }
}

resource "azurerm_resource_group" "rg" {
  name     = "rg-${local.suffix}"
  location = local.region
  tags     = local.common_tags
}

module "storage" {
    source  = "../modules/storage"
    name = "st${replace(local.suffix, "-", "")}"
    resource_group_name = azurerm_resource_group.rg.name
    location = local.region
    tags = local.common_tags
}

module "keyvault" {
    source = "../../modules/keyvault"
    name = "kv-${local.suffix}"
    resource_group_name = azurerm_resource_group.rg.name
    location = local.location
    tenant_id = data.azurerm_client_config.current.tenant_id
    tags = local.common_tags
}

# module "sql" { ... }
# module "appservice" { ... }

# --- Fase 4: Monitoring ---
# module "monitoring" { ... }

output "resource_group_name" {
    value = azurerm_resource_group.rg.name
}
output "storage_id" {
    value = module.storage.id
}

output "keyvault_id" {
    value = module.keyvault.id
}