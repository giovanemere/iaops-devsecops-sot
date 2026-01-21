# Guía de Contribución para AI

## Principios de Contribución

### 1. Consistencia
- Mantener el patrón de gates y evidencias
- Usar terminología estándar del dominio
- Seguir la estructura de navegación establecida

### 2. Operabilidad
- Todo contenido debe ser accionable
- Incluir comandos, scripts o procedimientos específicos
- Proporcionar ejemplos concretos

### 3. Auditabilidad
- Documentar evidencias requeridas
- Especificar criterios de aceptación
- Incluir puntos de validación

## Patrones de Contenido

### Template para Capacidades (Blueprints)

```markdown
# [Nombre de Capacidad]

## Overview
Descripción breve de la capacidad y su propósito.

## Flujo End-to-End
1. **Preparación**
   - Prerequisitos
   - Herramientas requeridas
   
2. **Implementación**
   - Pasos específicos
   - Comandos/scripts
   
3. **Validación**
   - Gates de calidad
   - Evidencias generadas

## Gates

### Gate QA
- **Criterios**: [lista específica]
- **Evidencias**: [artefactos requeridos]
- **Approver**: `group:default/qa`

### Gate Operaciones
- **Criterios**: [lista específica]
- **Evidencias**: [artefactos requeridos]
- **Approver**: `group:default/operations`

## Evidencias
- [ ] Evidencia 1: Descripción y ubicación
- [ ] Evidencia 2: Descripción y ubicación

## Cross-References
- Ver también: [Capacidad relacionada](../otra-capacidad/index.md)
- Prerequisito: [Hilo conductor](../versionamiento/index.md)

## Troubleshooting
Problemas comunes y soluciones.
```

### Template para Standards

```markdown
# [Nombre del Estándar]

## Propósito
Por qué existe este estándar.

## Scope
Qué cubre y qué no cubre.

## Reglas
1. **MUST**: Requisitos obligatorios
2. **SHOULD**: Recomendaciones fuertes
3. **MAY**: Opciones permitidas

## Implementación
Cómo aplicar el estándar.

## Validación
Cómo verificar cumplimiento.

## Excepciones
Proceso para solicitar excepciones.
```

## Convenciones de Escritura

### Estructura de Archivos
- `index.md`: Página principal de cada sección
- Subdirectorios para temas complejos
- Nombres en kebab-case

### Formato Markdown
- Headers: Usar # para títulos principales
- Listas: Usar - para bullets, 1. para numeradas
- Código: Usar ``` con lenguaje específico
- Links: Usar referencias relativas

### Metadatos
Incluir en cada archivo:
```yaml
---
title: "Título del Documento"
description: "Descripción breve"
owner: "group:default/team"
tags: ["tag1", "tag2"]
---
```

## Workflow de Contribución

### Para Contenido Nuevo
1. Identificar la sección apropiada
2. Crear estructura usando templates
3. Completar contenido siguiendo patrones
4. Validar links y referencias
5. Actualizar navegación en mkdocs.yml

### Para Contenido Existente
1. Revisar contenido actual
2. Identificar gaps o mejoras
3. Mantener consistencia con estilo existente
4. Actualizar cross-references si es necesario

## Herramientas Recomendadas

### Validación
- `markdownlint`: Validar formato Markdown
- `linkchecker`: Verificar links
- `mkdocs serve`: Preview local

### Automatización
- Pre-commit hooks para validación
- CI/CD para deployment
- Scheduled checks para links rotos

## Ejemplos de Buenas Prácticas

### ✅ Bueno
```markdown
## Implementar Pipeline CI/CD

1. **Crear archivo `.github/workflows/ci.yml`**:
   ```yaml
   name: CI
   on: [push, pull_request]
   jobs:
     test:
       runs-on: ubuntu-latest
       steps:
         - uses: actions/checkout@v2
         - run: npm test
   ```

2. **Validar configuración**:
   ```bash
   gh workflow run ci.yml
   ```

**Gate QA**: Pipeline debe pasar todos los tests
**Evidencia**: Badge de build status en README
```

### ❌ Malo
```markdown
## CI/CD
Configurar pipeline de CI/CD para el proyecto.
```

## Checklist de Calidad

- [ ] Contenido es accionable y específico
- [ ] Incluye gates y evidencias apropiadas
- [ ] Tiene cross-references relevantes
- [ ] Sigue convenciones de formato
- [ ] Links funcionan correctamente
- [ ] Ejemplos son completos y funcionales
