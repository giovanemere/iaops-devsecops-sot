# Despliegues (Estrategias)

Blueprint de despliegues alineado al mapa base del portal. [Source](https://www.genspark.ai/api/files/s/h6BlL39w)

## 1) Propósito
- Estandarizar despliegues con estrategias seguras (rolling/canary/blue-green).
- Minimizar riesgo con gates, observabilidad y rollback.

## 2) Entradas / Salidas

### Entradas
- Artefacto versionado y/o imagen aprobada para promoción. [Source](https://www.genspark.ai/api/files/s/t1i8qPZy)
- Config por ambiente (dev/stg/prod) y ventanas de cambio (Ops).
- Evidencias de pruebas (QA).

### Salidas
- Release desplegado y verificado
- Evidencias post-deploy
- Plan de rollback probado

## 3) Flujo Operable — 9 pasos
1. Seleccionar estrategia (rolling/canary/blue-green).
2. Verificar prerequisitos (config, secrets, capacity).
3. Gate de versionamiento (tag/release) [Source](https://www.genspark.ai/api/files/s/somRoKPy)
4. Gate de seguridad (si hay imagen): escaneo/aprobación [Source](https://www.genspark.ai/api/files/s/47m8eghd?cache_control=3600)
5. Gate QA: validación de pruebas y criterios de salida.
6. Gate Operaciones: ventana, runbook, rollback definido.
7. Deploy a dev/stg (según política).
8. Observabilidad post-deploy (SLO/SLI, logs, métricas, trazas).
9. Promoción a prod o rollback.

## 4) Gates y Aprobaciones (mínimo)
- QA: criterios de calidad
- Ops: ventana, rollback, monitoreo
- Sec: cuando implique imágenes, secretos o cambios de superficie

## 5) Evidencias mínimas
- evidencia de despliegue (job id / release id)
- evidencia de validación post-deploy (checklist)
- evidencia de rollback (si se ejecuta) o “rollback plan” firmado

## 6) Ejecutable (snippets)

### 6.1 Checklist post-deploy (plantilla)
- Healthchecks OK
- Errores 5xx bajo umbral
- Latencia P95 dentro de SLO
- Alertas bajo control
- Runbook actualizado

### 6.2 Plantilla de “rollback plan”
- Qué versión/digest regresar
- Comandos/acciones (placeholders)
- Criterio de activación del rollback
- Responsable (Ops)

## 7) Links cruzados
- Versionamiento (release/tag) [Source](https://www.genspark.ai/api/files/s/somRoKPy)
- Artefactos (qué se despliega) [Source](https://www.genspark.ai/api/files/s/t1i8qPZy)
- Manejo de Imágenes (promoción y operación) [Source](https://www.genspark.ai/api/files/s/l4Q1JPHE?cache_control=3600)
