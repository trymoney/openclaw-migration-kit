# 🚀 OpenClaw Migration Kit

<p align="center">
  <a href="#-features"><img src="https://img.shields.io/badge/Features-65%20Skills-blue?style=for-the-badge" alt="Features"></a>
  <a href="#-license"><img src="https://img.shields.io/badge/License-MIT-green?style=for-the-badge" alt="License"></a>
  <a href="#-version"><img src="https://img.shields.io/badge/Version-1.0.0-orange?style=for-the-badge" alt="Version"></a>
</p>

---

## 📋 Descripción

**OpenClaw Migration Kit** es un paquete completo de configuración, skills y recursos diseñado para clonar una instancia de OpenClaw optimizada con las mejores capacidades disponibles. Este kit permite replicar instantáneamente un entorno de trabajo de inteligencia artificial completamente configurado.

Este proyecto fue desarrollado para maximizar la productividad de OpenClaw mediante la integración de los skills más populares del ecosistema, herramientas de desarrollo profesional y recursos de automatización avanzados.

---

## ✨ Características Principales

### 🧠 Skills Avanzados (65 Incluidos)

| Categoría | Skills | Descripción |
|-----------|--------|-------------|
| **Desarrollo** | find-skills, browser-use, mcp-builder | Herramientas de desarrollo y automatización |
| **Documentos** | pdf, docx, pptx, xlsx | Manipulación profesional de documentos |
| **Diseño** | frontend-design, canvas-design, theme-factory | Interfaces y diseño gráfico |
| **Productividad** | superpowers, systematic-debugging | Workflows y metodologías de trabajo |
| **Video** | remotion-best-practices | Producción de video con React/Remotion |
| **Creación** | skill-creator | Desarrollo de nuevos skills |

### 📊 Estadísticas del Kit

```
├── 65 Skills instalados
├── 50+ Scripts de automatización
├── 130+ APIs documentadas
├── 4 Recursos de mejora
└── Documentación bilingüe
```

---

## 📦 Contenido del Kit

### ⚙️ Configuración del Sistema

- **`openclaw.json`** - Configuración completa del agente con todos los skills habilitados
- **`migrate.sh`** - Script de migración automatizado para instalación en un solo comando
- **`CHECKLIST.md`** - Lista de verificación detallada para instalación manual

### 🧠 Skills Destacados

#### Desarrollo y Automatización
- **find-skills** (251K+ instalaciones) - Motor de búsqueda avanzado para skills y archivos
- **browser-use** (32K+ instalaciones) - Automatización de navegador web con IA
- **mcp-builder** (10K+ instalaciones) - Creación de servidores MCP (Model Context Protocol)

#### Productividad y Workflows
- **superpowers** (22K+ instalaciones) - Framework de productividad avanzado con múltiples metodologías
- **systematic-debugging** - Sistema estructurado de debugging y resolución de problemas
- **verification-before-completion** - Framework de verificación automatizada antes de finalizar tareas

#### Documentos y Media
- **pdf** - Extracción y manipulación de documentos PDF
- **docx** - Creación y edición de documentos Word
- **pptx** - Generación de presentaciones PowerPoint
- **xlsx** - Manipulación de hojas de cálculo Excel

### 📁 Recursos del Workspace

| Recurso | Tamaño | Propósito |
|---------|--------|-----------|
| tokentally | 132 KB | Tracking de costos de tokens LLM |
| public-apis | 288 KB | Catálogo de 130+ APIs gratuitas |
| memU | 1 MB | Sistema de memoria persistente |
| agent-scripts | 604 KB | Scripts compartidos y utilidades |

---

## 🚀 Instalación Rápida

### Prerrequisitos

```bash
- OpenClaw v2026.2.15 o superior
- Node.js 18+
- Git
- npm o pnpm
```

### Método Automatizado

```bash
# 1. Clonar el repositorio
git clone https://github.com/trymoney/openclaw-migration-kit.git
cd openclaw-migration-kit

# 2. Ejecutar el script de migración
chmod +x migrate.sh
./migrate.sh

# 3. Reiniciar OpenClaw
openclaw gateway restart
```

### Método Manual

```bash
# 1. Copiar configuración
cp openclaw.json ~/.openclaw/openclaw.json

# 2. Instalar skills
cp -r skills/* ~/.npm-global/lib/node_modules/openclaw/skills/

# 3. Copiar workspace
cp -r workspace/* ~/.openclaw/workspace/

# 4. Copiar memoria (opcional)
cp -r memory/* ~/.openclaw/workspace/memory/

# 5. Reiniciar
openclaw gateway restart
```

---

## 📋 Checklist de Instalación

### Paso 1: Configuración Requerida
- [ ] Copiar `openclaw.json` a `~/.openclaw/`
- [ ] Editar credenciales de API según necesidad
- [ ] Configurar tokens de acceso

### Paso 2: Skills
- [ ] Verificar permisos de archivos
- [ ] Instalar dependencias npm si aplica
- [ ] Ejecutar script de validación

### Paso 3: Recursos
- [ ] Copiar recursos del workspace
- [ ] Configurar rutas de memoria
- [ ] Verificar scripts de automatización

### Paso 4: Verificación
- [ ] Ejecutar `openclaw skills list`
- [ ] Verificar skills cargados
- [ ] Probar funcionalidad básica

---

## 🔧 Configuración de API Keys

Este kit incluye soporte para múltiples servicios. Deberás configurar tus propias credenciales:

```json
{
  "skills": {
    "entries": {
      "github": { "enabled": true },
      "notion": { "env": { "NOTION_API_KEY": "tu-key" } },
      "openai-image-gen": { "env": { "OPENAI_API_KEY": "tu-key" } },
      "gemini": { "env": { "GEMINI_API_KEY": "tu-key" } },
      "sag": { "env": { "ELEVENLABS_API_KEY": "tu-key" } }
    }
  }
}
```

---

## 📊 Métricas de Rendimiento

### Skills por Categoría

| Categoría | Cantidad | Porcentaje |
|-----------|----------|------------|
| Desarrollo | 15 | 23% |
| Documentos | 8 | 12% |
| Diseño | 10 | 15% |
| Productividad | 12 | 18% |
| Cloud/Infra | 8 | 12% |
| Utilidades | 12 | 18% |

---

## 📝 Notas Importantes

### ⚠️ Limitaciones Conocidas

1. **Rate Limits**: Durante la clonación inicial se alcanzaron límites de GitHub API
2. **macOS vs Linux**: 7 skills son específicos de macOS (apple-notes, bear-notes, etc.)
3. **API Keys**: Debes configurar tus propias credenciales para servicios externos
4. **Contraseñas**: Nunca almacenes contraseñas en el kit

### 🔒 Seguridad

- Este kit no contiene contraseñas ni tokens sensibles
- Todas las credenciales deben ser configuradas por el usuario final
- Se recomienda usar variables de entorno para datos sensibles

---

## 🛠️ Desarrollo y Contribución

### Agregar Nuevos Skills

```bash
# 1. clonar el skill
git clone https://github.com/autor/skill-name.git

# 2. Copiar a la carpeta de skills
cp -r skill-name ~/.npm-global/lib/node_modules/openclaw/skills/

# 3. Agregar a la configuración
# Editar openclaw.json y agregar el skill
```

### Crear un Nuevo Release

```bash
# 1. Actualizar versión
nano CHANGELOG.md

# 2. Crear tag
git tag -a v1.0.1 -m "Release v1.0.1"

# 3. Subir cambios
git push origin main --tags
```

---

## 📄 Licencia

Este proyecto está bajo la licencia MIT. Consulta el archivo [LICENSE](LICENSE) para más detalles.

---

## 👤 Autor

**trymoney**

- GitHub: [@trymoney](https://github.com/trymoney)
- Repositorio principal: [trymoney](https://github.com/trymoney?tab=repositories)

---

## 📞 Soporte

Si tienes problemas o preguntas:

1. Revisa la [documentación](README.md)
2. Consulta el [checklist de instalación](CHECKLIST.md)
3. Abre un issue en GitHub

---

## 🙏 Agradecimientos

- [OpenClaw](https://github.com/openclaw/openclaw) - Framework principal
- [skills.sh](https://skills.sh/) - Directorio de skills
- [@steipete](https://github.com/steipete) - Repositorios de referencia
- [Anthropic](https://github.com/anthropics) - Skills de Anthropic
- [Vercel](https://github.com/vercel-labs) - Skills de Vercel

---

<p align="center">
  Desarrollado con ❤️ por trymoney
</p>
