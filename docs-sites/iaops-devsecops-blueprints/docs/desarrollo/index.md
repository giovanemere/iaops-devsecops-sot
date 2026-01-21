# Desarrollo

Blueprint de desarrollo: cómo nace y se mantiene un repo “portal-ready”.

## 1) Propósito
- Onboarding consistente
- Docs-as-code obligatoria
- Metadatos en catálogo y ownership

## 2) DoD mínimo por repo (operable)
- `catalog-info.yaml` en raíz (owner/system/lifecycle/tags)
- `mkdocs.yml` + `docs/index.md`
- README de usuario
- pipeline CI para publicar TechDocs (GH/ADO)
- versionamiento por tags [Source](https://www.genspark.ai/api/files/s/somRoKPy)

## 3) Flujo Operable — 6 pasos
1. Crear repo desde Golden Path (o onboard existente)
2. Validar naming ADS (si aplica)
3. Añadir/validar `catalog-info.yaml` y TechDocs
4. Ejecutar pipeline de docs (DEV)
5. Publicar evidencias mínimas (testing/security)
6. Registrar entidad y docs en Backstage (descubiertas por provider)

## 4) Ejecutable (snippets)

### 4.1 `catalog-info.yaml` mínimo (ejemplo)
```yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: ejemplo-servicio
  annotations:
    backstage.io/techdocs-ref: dir:.
spec:
  type: service
  lifecycle: production
  owner: group:default/coe-platform
```

## 5) Links cruzados
- Artefactos [Source](https://www.genspark.ai/api/files/s/t1i8qPZy)
- Manejo de Imágenes (operación) [Source](https://www.genspark.ai/api/files/s/l4Q1JPHE?cache_control=3600)
