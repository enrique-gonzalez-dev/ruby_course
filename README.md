# Curso Ruby on Rails - Sitio Web

Este repositorio contiene el código fuente del sitio web del **Curso Completo de Ruby on Rails**, desplegado usando GitHub Pages.

## 🌐 Ver el Sitio Web

El sitio está disponible en: **https://enrique-gonzalez-dev.github.io/ruby_course/**

## 📁 Estructura del Sitio

```
/
├── _config.yml          # Configuración de Jekyll
├── _layouts/            # Layouts personalizados
├── index.md             # Página principal
├── modulos.md           # Lista de módulos
├── recursos.md          # Recursos adicionales
├── Gemfile              # Dependencias de Jekyll
└── curso-ruby-rails/    # Contenido del curso
    ├── modulo-01-02-fundamentos/
    ├── modulo-03-04-estructuras-control/
    ├── modulo-05-06-metodos/
    ├── modulo-07-08-poo-basica/
    ├── modulo-09-10-poo-avanzada/
    ├── modulo-11-12-rails/
    ├── modulo-13-14-rails-intermedio/
    └── modulo-15-16-rails-avanzado/
```

## 🚀 Cómo Desplegar

### Opción 1: GitHub Pages (Automático)

1. Haz push de tu código a GitHub
2. Ve a Settings → Pages en tu repositorio
3. Selecciona la rama `main` como fuente
4. GitHub Pages construirá y desplegará automáticamente

### Opción 2: Desarrollo Local

```bash
# Instalar dependencias
bundle install

# Ejecutar servidor local
bundle exec jekyll serve

# Ver en http://localhost:4000
```

## 🔧 Configuración Inicial

### 1. Configurar GitHub Pages

En tu repositorio de GitHub:
1. Ve a **Settings** → **Pages**
2. En **Source**, selecciona **Deploy from a branch**
3. Elige **main** branch y **/ (root)**
4. Haz clic en **Save**

### 2. Personalizar la Configuración

Edita `_config.yml` para personalizar:
- `title`: Título del sitio
- `description`: Descripción del curso
- `baseurl`: Tu nombre de repositorio (ej: "/ruby-course")
- `url`: Tu URL de GitHub Pages

```yaml
title: "Tu Curso de Ruby on Rails"
description: "Tu descripción personalizada"
baseurl: "/tu-repositorio"
url: "https://tu-usuario.github.io"
```

## 📝 Añadir Contenido

### Crear Nueva Página

```markdown
---
layout: page
title: "Título de la Página"
permalink: /url-personalizada/
---

# Contenido de tu página
```

### Añadir Nuevo Módulo

1. Crea una carpeta en `curso-ruby-rails/`
2. Añade un `README.md` con front matter:

```markdown
---
layout: modulo
title: "Nombre del Módulo"
progress: 25
next_module:
  title: "Siguiente Módulo"
  url: "/ruby_course/ruta-del-siguiente/"
---

# Contenido del módulo
```

## 🎨 Personalización

### Estilos CSS

Los estilos están incluidos inline en las páginas. Para estilos globales, crea:
```css
/* assets/css/custom.css */
```

Y añádelo a `_config.yml`:
```yaml
plugins:
  - jekyll-feed
  - jekyll-sitemap
  - jekyll-seo-tag

# Custom CSS
sass:
  sass_dir: _sass
  style: compressed
```

### Layout Personalizado

Crea layouts en `_layouts/` para diferentes tipos de contenido:
- `default.html` - Layout base
- `page.html` - Páginas estáticas
- `modulo.html` - Módulos del curso

## 🔍 SEO y Optimización

El sitio incluye:
- ✅ jekyll-seo-tag para metadatos
- ✅ jekyll-sitemap para sitemap.xml
- ✅ Estructura semántica HTML5
- ✅ Responsive design
- ✅ Navegación accesible

## 🤝 Contribuir

1. Fork el repositorio
2. Crea una rama: `git checkout -b feature/nueva-funcionalidad`
3. Haz commit: `git commit -am 'Añadir nueva funcionalidad'`
4. Push: `git push origin feature/nueva-funcionalidad`
5. Abre un Pull Request

## 📄 Licencia

Este proyecto está bajo la Licencia MIT. Ver `LICENSE` para más detalles.

## 🆘 Soporte

- 📧 Email: tu-email@ejemplo.com
- 🐛 Issues: [GitHub Issues](https://github.com/tu-usuario/ruby_course/issues)
- 💬 Discussions: [GitHub Discussions](https://github.com/tu-usuario/ruby_course/discussions)

---

**¡Feliz aprendizaje con Ruby on Rails! 🚀**