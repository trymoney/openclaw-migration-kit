#!/bin/bash
# ============================================
# OpenClaw Migration Kit
# Instala todas las mejoras en un nuevo OpenClaw
# ============================================

set -e

echo "============================================"
echo "  OpenClaw Migration Kit"
echo "============================================"
echo ""

# Colores
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Funciones
log_info() { echo -e "${GREEN}[INFO]${NC} $1"; }
log_warn() { echo -e "${YELLOW}[WARN]${NC} $1"; }

# Verificar que estamos en un sistema con OpenClaw
if [ ! -d "$HOME/.openclaw" ]; then
    log_warn "No se encontró ~/.openclaw. ¿Estás seguro de que OpenClaw está instalado?"
    exit 1
fi

echo "Paso 1/6: Copiando configuración..."
cp -f openclaw.json ~/.openclaw/openclaw.json 2>/dev/null || log_warn "No se pudo copiar openclaw.json"
log_info "Configuración copiada"

echo ""
echo "Paso 2/6: Copiando skills..."
if [ -d "skills/" ]; then
    cp -r skills/* ~/.npm-global/lib/node_modules/openclaw/skills/
    log_info "Skills instalados"
else
    log_warn "No se encontró carpeta skills/"
fi

echo ""
echo "Paso 3/6: Copiando workspace..."
if [ -d "workspace/" ]; then
    cp -r workspace/* ~/.openclaw/workspace/
    log_info "Workspace copiado"
else
    log_warn "No se encontró carpeta workspace/"
fi

echo ""
echo "Paso 4/6: Copiando recursos de mejora..."
if [ -d "improvements/" ]; then
    cp -r improvements/* ~/.openclaw/workspace/improvements/
    log_info "Mejoras copiadas"
else
    log_warn "No se encontró carpeta improvements/"
fi

echo ""
echo "Paso 5/6: Copiando memoria..."
if [ -d "memory/" ]; then
    cp -r memory/* ~/.openclaw/workspace/memory/
    log_info "Memoria copiada"
else
    log_warn "No se encontró carpeta memory/"
fi

echo ""
echo "Paso 6/6: Reiniciando OpenClaw..."
if command -v openclaw &> /dev/null; then
    openclaw gateway restart 2>/dev/null || log_warn "No se pudo reiniciar OpenClaw"
    log_info "OpenClaw reiniciado"
else
    log_warn "Comando 'openclaw' no encontrado"
fi

echo ""
echo "============================================"
echo "  Migración completada!"
echo "============================================"
echo ""
echo "Próximos pasos:"
echo "1. Verifica los skills: openclaw skills list"
echo "2. Configura las API keys necesarias"
echo "3. Reinicia tu sesión de OpenClaw"
echo ""
