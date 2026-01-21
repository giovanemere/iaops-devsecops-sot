# IAOPS/DevSecOps SOT - Contexto para AI

## Propósito del Repositorio

Este repositorio contiene la **Source of Truth (SOT)** para la documentación de IAOPS/DevSecOps, organizada en múltiples sitios de documentación usando MkDocs y TechDocs.

## Estructura del Proyecto

```
iaops-devsecops-sot/
├── docs-sites/
│   ├── iaops-devsecops-blueprints/    # Flujos y capacidades end-to-end
│   ├── iaops-devsecops-standards/     # Estándares corporativos
│   ├── iaops-devsecops-tooling/       # Herramientas y TaaS
│   └── iaops-devsecops-training/      # Contenido de entrenamiento
└── docs/
    └── ai/                            # Contexto para AI (este directorio)
```

## Componentes Principales

### 1. Blueprints (Componente Principal)
- **Ubicación**: `docs-sites/iaops-devsecops-blueprints/`
- **Propósito**: Flujos operables y auditables con gates y evidencias
- **Estructura**: Basada en un mapa de capacidades con hilo conductor
- **Capacidades**: IaC, Despliegues, Seguridad, Mobile, Pruebas, Data, Desarrollo, Observabilidad

### 2. Standards
- **Ubicación**: `docs-sites/iaops-devsecops-standards/`
- **Propósito**: Estándares corporativos para adopción
- **Incluye**: TechDocs, Feature Flags, Integraciones, Naming, Tech Radar, Git Versioning

### 3. Tooling
- **Ubicación**: `docs-sites/iaops-devsecops-tooling/`
- **Propósito**: Documentación de herramientas y TaaS (Tools as a Service)

### 4. Training
- **Ubicación**: `docs-sites/iaops-devsecops-training/`
- **Propósito**: Contenido de entrenamiento por niveles (Junior, Intermedio, Pro)

## Tecnologías Utilizadas

- **MkDocs**: Generador de sitios de documentación
- **TechDocs**: Plugin para integración con Backstage
- **Markdown**: Formato de documentación
- **YAML**: Configuración y metadatos

## Conceptos Clave

### Gates y Evidencias
- Puntos de aprobación en los flujos (QA, Operaciones)
- Evidencias asociadas a cada paso del proceso
- Auditabilidad completa del proceso

### Hilo Conductor
Flujo principal recomendado:
1. **Versionamiento** → Estrategias de versionado
2. **Artefactos** → Gestión de artefactos
3. **Manejo de Imágenes** → Estrategia, Seguridad, Operación

### Owners/Responsables
- CoE/Plataforma: `group:default/coe-platform`
- Arquitectura: `group:default/architecture`
- QA: `group:default/qa`
- Operaciones: `group:default/operations`
- Seguridad: `group:default/security`

## Patrones de Uso

### Para Desarrolladores
1. Seguir el hilo conductor (Versionamiento → Artefactos → Imágenes)
2. Aplicar la capacidad específica (IaC, Despliegues, etc.)
3. Cumplir gates y generar evidencias

### Para Arquitectos
- Revisar estándares corporativos
- Validar cumplimiento de tech radar
- Asegurar integración con herramientas

### Para Operaciones
- Validar gates operacionales
- Revisar evidencias de despliegue
- Monitorear observabilidad

## Estado Actual

- **Blueprints**: Estructura completa con 8 capacidades principales
- **Standards**: Estándares básicos definidos
- **Tooling**: En desarrollo (TaaS)
- **Training**: Niveles básicos definidos

## Próximos Pasos Recomendados

1. Completar contenido de capacidades faltantes
2. Implementar gates automatizados
3. Integrar con herramientas de CI/CD
4. Expandir contenido de training
