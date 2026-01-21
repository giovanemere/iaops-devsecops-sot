# Glosario de Términos IAOPS/DevSecOps

## Términos Clave

### A
- **Artefactos**: Productos generados durante el ciclo de desarrollo (binarios, imágenes, documentación)
- **ADS**: Application Development Standards - Estándares de desarrollo de aplicaciones

### B
- **Blueprints**: Flujos y procesos end-to-end documentados y operables

### C
- **CoE**: Center of Excellence - Centro de excelencia
- **Cross-References**: Enlaces entre capacidades y documentos relacionados

### D
- **DevSecOps**: Integración de seguridad en el ciclo DevOps

### E
- **Evidencias**: Artefactos que demuestran cumplimiento de criterios
- **End-to-End**: Flujo completo desde desarrollo hasta producción

### G
- **Gates**: Puntos de control y aprobación en los flujos
- **Governance**: Modelo de gobierno y toma de decisiones

### H
- **Hilo Conductor**: Flujo principal recomendado (Versionamiento → Artefactos → Imágenes)

### I
- **IaC**: Infrastructure as Code - Infraestructura como código
- **IAOPS**: Infrastructure and Operations - Infraestructura y operaciones

### O
- **Operable**: Que puede ser ejecutado y operado en la práctica
- **Owners**: Responsables de cada área o capacidad

### S
- **SOT**: Source of Truth - Fuente única de verdad
- **Standards**: Estándares corporativos y mejores prácticas

### T
- **TaaS**: Tools as a Service - Herramientas como servicio
- **TechDocs**: Sistema de documentación técnica integrado con Backstage
- **Tech Radar**: Evaluación y recomendación de tecnologías

## Roles y Responsabilidades

### Equipos
- **CoE/Plataforma**: `group:default/coe-platform`
- **Arquitectura**: `group:default/architecture`
- **QA**: `group:default/qa`
- **Operaciones**: `group:default/operations`
- **Seguridad**: `group:default/security`

### Responsabilidades por Rol

#### CoE/Plataforma
- Governance general del sistema
- Definición de estándares globales
- Coordinación entre equipos

#### Arquitectura
- Diseño de soluciones
- Validación de patrones
- Tech radar y evaluación tecnológica

#### QA
- Gates de calidad
- Validación de testing
- Criterios de aceptación

#### Operaciones
- Gates operacionales
- Monitoreo y observabilidad
- Procedimientos de despliegue

#### Seguridad
- Gates de seguridad
- Validación de vulnerabilidades
- Compliance y auditoría

## Capacidades Principales

### Hilo Conductor
1. **Versionamiento**: Estrategias de versionado de código y artefactos
2. **Artefactos**: Gestión del ciclo de vida de artefactos
3. **Manejo de Imágenes**: Estrategia, seguridad y operación de imágenes

### Capacidades Especializadas
- **IaC**: Infraestructura como código
- **Despliegues**: Estrategias de deployment
- **Seguridad**: Prácticas de seguridad integrada
- **Mobile**: Desarrollo y despliegue móvil
- **Pruebas**: Estrategias de testing
- **Data**: Gestión de datos y bases de datos
- **Desarrollo**: Prácticas de desarrollo
- **Observabilidad**: Monitoreo y logging

## Patrones y Conceptos

### Gate Pattern
Punto de control con:
- Criterios específicos
- Evidencias requeridas
- Approver designado

### Evidence Pattern
Artefacto que demuestra:
- Cumplimiento de criterios
- Trazabilidad del proceso
- Auditabilidad

### Cross-Reference Pattern
Enlaces que conectan:
- Capacidades relacionadas
- Prerequisitos
- Dependencias

## Herramientas y Tecnologías

### Documentación
- **MkDocs**: Generador de sitios estáticos
- **Markdown**: Formato de documentación
- **TechDocs**: Plugin para Backstage

### Integración
- **Backstage**: Plataforma de developer portal
- **GitHub/Azure DevOps**: Sistemas de control de versiones
- **CI/CD**: Pipelines de integración continua

### Validación
- **markdownlint**: Validación de formato
- **linkchecker**: Verificación de enlaces
- **Pre-commit**: Hooks de validación
