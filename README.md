# IAOPS/DevSecOps SOT

Source of Truth para documentación IAOPS/DevSecOps con múltiples sitios MkDocs.

## Estructura

```
├── docs-sites/
│   ├── iaops-devsecops-blueprints/    # Flujos end-to-end
│   ├── iaops-devsecops-standards/     # Estándares corporativos  
│   ├── iaops-devsecops-tooling/       # Herramientas y TaaS
│   └── iaops-devsecops-training/      # Contenido de entrenamiento
└── docs/ai/                           # Contexto para AI
```

## Desarrollo Local

### Instalación
```bash
pip install -r requirements.txt
```

### Servir sitios individuales
```bash
cd docs-sites/iaops-devsecops-tooling
mkdocs serve --dev-addr 127.0.0.1:8003
```

### Servir todos los sitios
```bash
./serve-all.sh
```

## Sitios Disponibles

- **Blueprints**: http://127.0.0.1:8000 - Flujos operables con gates
- **Standards**: http://127.0.0.1:8001 - Estándares corporativos
- **Tooling**: http://127.0.0.1:8002 - Herramientas y TaaS
- **Training**: http://127.0.0.1:8003 - Contenido de entrenamiento

## Integración TechDocs

Cada sitio incluye `catalog-info.yaml` para integración con Backstage.

## Contribución

Ver [docs/ai/contribution-guide.md](docs/ai/contribution-guide.md) para patrones y templates.
