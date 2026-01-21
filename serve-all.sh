#!/bin/bash
# Script para servir todos los sitios de documentación

echo "🚀 Iniciando servidores MkDocs..."

# Función para servir un sitio
serve_site() {
    local site_name=$1
    local port=$2
    local path="docs-sites/$site_name"
    
    if [ -d "$path" ]; then
        echo "📖 Sirviendo $site_name en puerto $port"
        cd "$path"
        mkdocs serve --dev-addr "127.0.0.1:$port" &
        cd - > /dev/null
    else
        echo "❌ No se encontró el directorio $path"
    fi
}

# Servir cada sitio en un puerto diferente
serve_site "iaops-devsecops-blueprints" 8000
serve_site "iaops-devsecops-standards" 8001  
serve_site "iaops-devsecops-tooling" 8002
serve_site "iaops-devsecops-training" 8003

echo ""
echo "📋 Sitios disponibles:"
echo "   • Blueprints: http://127.0.0.1:8000"
echo "   • Standards:  http://127.0.0.1:8001" 
echo "   • Tooling:    http://127.0.0.1:8002"
echo "   • Training:   http://127.0.0.1:8003"
echo ""
echo "⏹️  Para detener: pkill -f 'mkdocs serve'"

# Mantener el script corriendo
wait
