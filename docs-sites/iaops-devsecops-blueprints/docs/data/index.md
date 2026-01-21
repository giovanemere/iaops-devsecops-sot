# Data / Base de Datos (BD)

Blueprint de data/BD para cambios seguros y trazables.

## 1) Propósito
- Migraciones controladas
- Backups/restore definidos
- Evidencias auditables

## 2) Flujo Operable — 9 pasos
1. Identificar tipo de cambio (schema/data/config)
2. Definir migración versionada (scripts)
3. Pruebas en dev/stg (con datos representativos cuando aplique)
4. Gate QA: validación funcional y regresión
5. Gate Seguridad: acceso, cifrado, secretos
6. Gate Operaciones: ventana de cambio + rollback/restore
7. Ejecutar migración en prod
8. Validación post-change
9. Evidencias + runbook actualizado

## 3) Evidencias mínimas
- scripts de migración versionados
- evidencia de ejecución (logs)
- aprobación Ops + QA
- plan de rollback/restore

## 4) Ejecutable (snippets)

### 4.1 Estructura sugerida de migraciones
```text
db/
  migrations/
    V001__init.sql
    V002__add_column.sql
  rollback/
    R002__remove_column.sql
```

## 5) Links cruzados
- Versionamiento (tags) [Source](https://www.genspark.ai/api/files/s/somRoKPy)
- Observabilidad (monitoreo post-migración)
