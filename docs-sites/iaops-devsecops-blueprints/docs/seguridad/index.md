# Seguridad (capabilities)

Este capítulo define el blueprint de seguridad y gates. Alineado al mapa base. [Source](https://www.genspark.ai/api/files/s/h6BlL39w)

## 1) Propósito
- Prevenir promoción de cambios inseguros
- Estandarizar excepciones con aprobación y evidencias

## 2) Alcance (vendor-neutral)
- SAST (análisis estático)
- SCA (dependencias)
- Escaneo de contenedores (si aplica)
- Controles de secretos (no exponer tokens/keys)
- Evidencias y excepciones

## 3) Flujo Operable — 8 pasos
1. Definir política mínima por tipo de componente (ms/ml/ft/mf/iac).
2. Ejecutar análisis (SAST/SCA) en PR.
3. Ejecutar escaneo de imagen (si hay contenedor).
4. Evaluar severidad (Critical/High bloquea por defecto).
5. Gate QA: calidad funcional/no funcional cuando aplique.
6. Gate Seguridad: aprobación o excepción documentada.
7. Gate Operaciones: aceptación de riesgo operacional + plan de rollback.
8. Promoción con evidencias anexas.

## 4) Evidencias mínimas
- reporte de escaneo (formato libre: json/pdf/sarif)
- registro de aprobación o excepción
- link a tag/release y artefacto asociado
- si aplica imagen: evidencia de “aprobada para promoción” [Source](https://www.genspark.ai/api/files/s/47m8eghd?cache_control=3600)

## 5) Ejecutable (plantillas)

### 5.1 Plantilla “excepción”
- Descripción del riesgo
- Justificación
- Tiempo de vigencia
- Aprobadores: Seguridad + Operaciones
- Controles compensatorios
- Evidencias adjuntas

### 5.2 Checklist de secretos
- No hardcode de tokens
- Variables en secret manager
- Rotación y auditoría habilitadas

## 6) Link cruzado clave
- Manejo de Imágenes (2/3): Seguridad y escaneo [Source](https://www.genspark.ai/api/files/s/47m8eghd?cache_control=3600)
