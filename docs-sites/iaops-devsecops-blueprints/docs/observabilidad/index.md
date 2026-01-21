# Observabilidad

Blueprint de observabilidad alineado al mapa base (gate de Operaciones). [Source](https://www.genspark.ai/api/files/s/h6BlL39w)

## 1) Propósito
- Detectar degradación temprano
- Habilitar decisiones de promoción/rollback basadas en señales
- Runbooks operables

## 2) Señales mínimas (operable)
- Logs: errores y eventos relevantes
- Métricas: latencia, throughput, errores, saturación
- Trazas: rutas críticas (cuando aplique)
- SLO/SLI: objetivos definidos por servicio (mínimo para prod)

## 3) Flujo Operable — 8 pasos
1. Definir SLO/SLI por servicio
2. Definir dashboards mínimos
3. Definir alertas mínimas (error rate/latencia)
4. Gate Operaciones: readiness de observabilidad para prod
5. Post-deploy verification (checks)
6. Gestión de incidentes (runbook)
7. Postmortem (si aplica)
8. Mejora continua del blueprint

## 4) Evidencias mínimas
- link a dashboards (o captura)
- definición de alertas
- runbook por servicio
- registro de incidentes/postmortem (si aplica)

## 5) Ejecutable (plantillas)

### 5.1 Plantilla runbook
- Contexto
- Síntomas
- Checks
- Mitigación
- Rollback
- Contactos/owner

## 6) Links cruzados
- Despliegues (post-deploy checks)
- Manejo de Imágenes (operación y rollback) [Source](https://www.genspark.ai/api/files/s/l4Q1JPHE?cache_control=3600)
