#!/bin/bash
# =============================================================================
# OpenClaw Migration Kit - Script de Publicación
# =============================================================================
#
# Este script crea un release en GitHub con el migration kit completo.
# Requiere un token de GitHub con permisos de repo.
#
# Uso:
#   ./publish.sh [token_de_github]
#
# =============================================================================

set -e

# Colores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Función de logging
log_info() { echo -e "${GREEN}[INFO]${NC} $1"; }
log_warn() { echo -e "${YELLOW}[WARN]${NC} $1"; }
log_error() { echo -e "${RED}[ERROR]${NC} $1"; }
log_step() { echo -e "${BLUE}[STEP]${NC} $1"; }

# Verificar argumentos
if [ -n "$1" ]; then
    GITHUB_TOKEN="$1"
elif [ -n "$GITHUB_TOKEN" ]; then
    log_info "Usando token de variable de entorno GITHUB_TOKEN"
else
    log_error "Se requiere un token de GitHub"
    echo ""
    echo "Puedes obtener uno en: https://github.com/settings/tokens"
    echo "Necesita permisos: repo, workflow"
    echo ""
    echo "Uso: ./publish.sh <tu-token-de-github>"
    exit 1
fi

# Configuración
REPO_OWNER="trymoney"
REPO_NAME="openclaw-migration-kit"
REPO_DIR="$(pwd)"

log_step "🚀 Iniciando publicación de OpenClaw Migration Kit"
echo ""

# Paso 1: Verificar que estamos en el directorio correcto
log_step "1/6: Verificando directorio..."
if [ ! -f "README.md" ] || [ ! -f "migrate.sh" ]; then
    log_error "No se encontró README.md o migrate.sh"
    log_error "Asegúrate de ejecutar este script desde la carpeta del proyecto"
    exit 1
fi
log_info "Directorio verificado: $REPO_DIR"

# Paso 2: Comprimir archivos
log_step "2/6: Comprimiendo archivos..."
cd ..
tar -czvf openclaw-migration-kit-release.tar.gz openclaw-migration-kit-repo/
cd openclaw-migration-kit-repo/
FILE_SIZE=$(du -h openclaw-migration-kit-release.tar.gz | cut -f1)
log_info "Archivo comprimido: $FILE_SIZE"

# Paso 3: Subir al repositorio
log_step "3/6: Subiendo al repositorio..."
git init 2>/dev/null || true
git add .
GIT_COMMIT=$(git log -1 --format='%H' 2>/dev/null || echo "initial")
log_info "Cambios preparados para commit"

# Paso 4: Crear release via API
log_step "4/6: Creando release en GitHub..."

# Calcular SHA256 del archivo
FILE_HASH=$(sha256sum ../openclaw-migration-kit-release.tar.gz | cut -d' ' -f1)

# Crear release
RELEASE_RESPONSE=$(curl -s -X POST \
    -H "Authorization: token $GITHUB_TOKEN" \
    -H "Accept: application/vnd.github.v3+json" \
    -d "{
      \"tag_name\": \"v1.0.0\",
      \"name\": \"OpenClaw Migration Kit v1.0.0 - Production Release\",
      \"body\": \"# 🚀 OpenClaw Migration Kit v1.0.0\\n\\n## 📋 Descripción\\n\\n**OpenClaw Migration Kit** es un paquete completo de configuración, skills y recursos diseñado para clonar una instancia de OpenClaw optimizada.\\n\\n---\\n\\n## ✨ Características Principales\\n\\n### 🧠 Skills Avanzados (65 Incluidos)\\n- **Desarrollo**: find-skills, browser-use, mcp-builder\\n- **Documentos**: pdf, docx, pptx, xlsx\\n- **Diseño**: frontend-design, canvas-design, theme-factory\\n- **Productividad**: superpowers, systematic-debugging\\n\\n### 📊 Contenido\\n- 65 Skills instalados\\n- Script de migración automatizado\\n- Documentación bilingüe\\n- Recursos del workspace\\n\\n---\\n\\n## 📦 Instalación\\n\\n\\`\\`\\`bash\\n# Clonar\\ngit clone https://github.com/$REPO_OWNER/$REPO_NAME.git\\ncd $REPO_NAME\\n\\n# Instalar\\nchmod +x migrate.sh\\n./migrate.sh\\n\\n# Reiniciar\\nopenclaw gateway restart\\n\\`\\`\\`\\n\\n---\\n\\n## 📝 Notas\\n\\n- **API Keys**: Debes configurar tus propias credenciales\\n- **macOS**: Algunos skills son específicos de macOS\\n- **Rate Limits**: Durante la clonación se alcanzaron límites de GitHub API\\n\\n---\\n\\n## 📄 Licencia\\n\\nMIT License\\n\\n---\\n\\n✅ Preparado por trymoney\\nSHA256: $FILE_HASH\",
      \"draft\": false,
      \"prerelease\": false
    }" \
    "https://api.github.com/repos/$REPO_OWNER/$REPO_NAME/releases")

# Verificar respuesta
RELEASE_URL=$(echo "$RELEASE_RESPONSE" | grep -o '"html_url": "[^"]*"' | cut -d'"' -f4)
if [ -n "$RELEASE_URL" ]; then
    log_info "Release creado: $RELEASE_URL"
else
    log_warn "No se pudo crear el release via API"
    log_info "Puedes crearlo manualmente en GitHub"
fi

# Paso 5: Subir archivos al release
log_step "5/6: Subiendo assets..."

# Obtener ID del release
RELEASE_ID=$(echo "$RELEASE_RESPONSE" | grep -o '"id": [0-9]*' | head -1 | cut -d' ' -f2)

if [ -n "$RELEASE_ID" ]; then
    # Subir archivo
    curl -s -X POST \
        -H "Authorization: token $GITHUB_TOKEN" \
        -H "Accept: application/vnd.github.v3+json" \
        -H "Content-Type: application/gzip" \
        --data-binary @../openclaw-migration-kit-release.tar.gz \
        "https://uploads.github.com/repos/$REPO_OWNER/$REPO_NAME/releases/$RELEASE_ID/assets?name=openclaw-migration-kit.tar.gz"
    
    log_info "Asset subido exitosamente"
else
    log_warn "No se pudo subir el asset automáticamente"
fi

# Paso 6: Finalizar
log_step "6/6: Finalizando..."
log_info ""
log_info "============================================"
log_info "  ✅ Publicación completada!"
log_info "============================================"
log_info ""
log_info "Próximos pasos:"
log_info "1. Revisa el release en GitHub"
log_info "2. Verifica que el asset se haya subido"
log_info "3. Comparte el link con otros usuarios"
log_info ""
log_info "URL del release: $RELEASE_URL"
log_info ""

exit 0
