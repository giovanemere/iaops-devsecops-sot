# Pruebas

Blueprint de pruebas y Gate QA. Alineado al mapa base (Aprobador Líder QA). [Source](https://www.genspark.ai/api/files/s/h6BlL39w)

## 1) Propósito
- Definir una estrategia de pruebas consistente por tipo de componente
- Estandarizar evidencias para promoción

## 2) Estrategia (operable)
- Unitarias: obligatorias
- Integración: según dependencias
- E2E/UI: según criticidad y tipo (ft/mf/mobile)
- No funcionales: performance/seguridad cuando aplique

## 3) Flujo Operable — 7 pasos
1. Definir matriz de pruebas por tipo de componente
2. Ejecutar unit en PR
3. Ejecutar integración (si aplica)
4. Ejecutar E2E (si aplica)
5. Generar reporte de evidencias
6. Gate QA: aprobación o rechazo
7. Promoción (con evidencias anexas)

## 4) Evidencias mínimas
- reporte unit/integration/e2e
- cobertura (si aplica)
- registro de aprobación QA (PR/ticket)

## 5) Ejecutable (plantillas)

### 5.1 Matriz mínima (ejemplo)
- Backend ms/ml: unit + integration + contract tests (si aplica)
- Front ft/mf: unit + UI tests + e2e smoke
- IaC: validate + plan checks + policy checks
- Mobile: unit + UI smoke + perf básico

## 6) Links cruzados
- Versionamiento (tag) [Source](https://www.genspark.ai/api/files/s/somRoKPy)
- Despliegues (post-deploy checks)
