# Azure Portfolio — App Service + SQL + Key Vault + Observability

Infraestructura production-like en Azure, gestionada con Terraform y desplegada
vía Azure DevOps pipelines multi-stage con approvals.

## Arquitectura
![architecture](docs/architecture.png)

## Stack
| Servicio | Rol | Por qué |
|---|---|---|
| Storage Account | TF state remoto + assets | state con locking, assets privados |
| Key Vault | Secretos centralizados | cero secretos en código |
| Azure SQL (Serverless) | Base de datos | costo por uso, auto-pause |
| App Service (B1 Linux) | Hosting API | slots, Managed Identity |
| App Insights + Log Analytics | Observabilidad | trazas, métricas, logs central |
| Alertas + Action Group | Operación | 5xx, latencia, DTU, disponibilidad |

## Seguridad
- Managed Identity en lugar de connection strings
- Key Vault RBAC mode, soft-delete
- App Service: https_only, TLS 1.2, FTPS off
- Secretos vía Variable Group respaldado por Key Vault

## Cómo desplegar
1. Bootstrap del backend remoto (ver `docs/adr/003`)
2. Configurar Service Connection y Variable Group en ADO
3. Pipeline `ci-infra` → `cd-infra` (requiere approval)

## Costos
Estimado ~$10-25/mes en dev con uso ligero. Ver `docs/costs.md`.
**Teardown:** `terraform destroy` (documentado en `docs/teardown.md`).

## Decisiones de arquitectura
Ver `docs/adr/`.

## Challenges & Lessons Learned

### 1. Handling Provider Version Breaking Changes
A recurring challenge during the development of this project was dealing with syntax and structural differences across different versions of Terraform providers. 

An early example occurred while configuring the Storage module (`infra/modules/storage/main.tf`). Based on outdated documentation and older online tutorials, I initially wrote:

```hcl
resource "azurerm_storage_container" "assets" {
  name                  = "assets"
  storage_account_name  = azurerm_storage_account.this.name
  container_access_type = "private"
}

However, in the AzureRM provider version 3.100+ (and notably in the 4.x releases), the storage_account_name attribute was deprecated and replaced by storage_account_id.

#### Resolution & Takeaway:
While a simple fix once the root cause was identified, this mistake highlighted a crucial lesson: never blindly trust older tutorials. I learned to always validate resource schemas against the exact provider version documented in the official Terraform Registry. Going forward, I pinned the provider version in required_providers and enforced strict validation through terraform validate in the CI pipeline to catch these issues early.