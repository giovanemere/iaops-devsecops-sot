# IaC (Infraestructura como Código)

Este capítulo define el blueprint de IaC alineado al mapa base del portal. [Source](https://www.genspark.ai/api/files/s/h6BlL39w)

## 1) Propósito
- Estandarizar la provisión y cambios de infraestructura con trazabilidad.
- Garantizar promoción controlada por ambientes (dev → stg → prod) con gates y evidencias.
- Reducir drift y riesgos operacionales.

## 2) Alcance
- Terraform (arquetipos: `client` / `modu`) y CloudFormation (si aplica).
- Gestión de estado (state), variables y permisos.
- Validaciones, aprobación y evidencias.

## 3) Entradas / Salidas

### Entradas
- Repo IaC con naming estándar (ejemplos):
  - `periticket-tf-modu-azure-iac`
  - `periticket-tf-client-aws-iac`
  - `periticket-cf-aws-iac`
- Variables por ambiente (`dev/stg/prod`) y permisos/identidades.
- Estándares de versionamiento. [Source](https://www.genspark.ai/api/files/s/somRoKPy)

### Salidas
- Infra provisionada/actualizada.
- Evidencias: plan/apply logs, aprobaciones, inventario de outputs.
- Referencia cruzada a despliegues e imágenes si IaC despliega workloads.

## 4) Flujo Operable (vendor-neutral) — 10 pasos
1. **Selección de arquetipo** (`modu` reusable o `client` consumidor).
2. **Inicialización** del repo (README, owners, doc mínima, version base).  
3. **Definición de estado** (backend y locking) y variables por ambiente.
4. **Validaciones** (fmt/lint/validate).
5. **Plan** (dev) + revisión por pares.
6. **Gate QA (si aplica)**: pruebas de integración/validaciones contractuales.
7. **Gate Operaciones**: impacto, ventana de cambio, rollback de infra.
8. **Apply dev** (o sandbox) con evidencias.
9. **Promoción a stg/prod** con aprobaciones formales (sin “copy-paste” manual).
10. **Post-change**: verificación + observabilidad + actualización de catálogo y docs.

> Gate QA / Operaciones se refleja como en el mapa base. [Source](https://www.genspark.ai/api/files/s/h6BlL39w)

## 5) Gates y Aprobaciones
- **Arquitectura**: cambios en módulos base, patrones, redes, seguridad estructural.
- **QA**: validaciones y pruebas cuando IaC afecte rutas críticas.
- **Operaciones**: ventana de cambio, rollback, controles de acceso.
- **Seguridad**: políticas de cifrado/secretos/acceso (cuando aplique).

## 6) Evidencias mínimas (DoD)
- `plan` y `apply` logs por ambiente
- registro de aprobaciones (PR + ticket/registro interno)
- inventario de outputs (ej. archivo `outputs.json` o tabla en docs)
- link a la versión/tag asociada (trazabilidad) [Source](https://www.genspark.ai/api/files/s/somRoKPy)

## 7) Ejecutable (snippets y ejemplos)

### 7.1 Estructura mínima recomendada del repo IaC
```text
/
  catalog-info.yaml
  mkdocs.yml
  docs/index.md
  README.md
  modules/              # si es modu
  examples/             # si es modu
  env/
    dev.tfvars
    stg.tfvars
    prod.tfvars
```

### 7.2 Ejemplo de “evidencia” de ejecución (plantilla)
Crea/adjunta un archivo por run:
```text
evidence/
  dev/
    2026-01-21-plan.txt
    2026-01-21-apply.txt
  prod/
    2026-02-10-plan.txt
    2026-02-10-apply.txt
```

## 8) Links cruzados (hilo conductor)
- Versionamiento: cómo anclar IaC a tags y releases. [Source](https://www.genspark.ai/api/files/s/somRoKPy)
- Artefactos: si IaC empaqueta módulos o assets. [Source](https://www.genspark.ai/api/files/s/t1i8qPZy)
- Manejo de Imágenes: si IaC despliega contenedores, se heredan gates de imágenes. [Source](https://www.genspark.ai/api/files/s/QoH8Rhi8?cache_control=3600)
