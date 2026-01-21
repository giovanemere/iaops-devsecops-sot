# Mobile

Blueprint para aplicaciones móviles (si aplica). Alineado al mapa base. [Source](https://www.genspark.ai/api/files/s/h6BlL39w)

## 1) Propósito
- Liberaciones trazables
- Gates claros para QA y Operaciones (cuando aplica)
- Evidencias de calidad y observabilidad (crashes/performance)

## 2) Entradas / Salidas

### Entradas
- Versión/tag (release) [Source](https://www.genspark.ai/api/files/s/somRoKPy)
- Evidencias de pruebas
- Notas de release

### Salidas
- Build firmado (si aplica)
- Release desplegado (store/MDM/canal interno)
- Evidencias (testing + observabilidad)

## 3) Flujo Operable — 8 pasos
1. Versionamiento del release
2. Build
3. Pruebas automatizadas (unit/UI)
4. Gate QA (criterios de aceptación)
5. Seguridad (dependencias/secretos)
6. Publicación a canal (stg/beta/prod)
7. Observabilidad (crash/perf)
8. Rollback/Hotfix (si aplica)

## 4) Ejecutable (plantillas)
- Checklist QA: smoke + regresión + performance básico
- Evidencias: reporte de pruebas + release notes + crash-free rate

## 5) Links cruzados
- Versionamiento (release/tag) [Source](https://www.genspark.ai/api/files/s/somRoKPy)
- Pruebas (estrategia y evidencias)
- Observabilidad (métricas y alertas)
