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