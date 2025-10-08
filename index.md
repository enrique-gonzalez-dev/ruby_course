---
layout: default
title: "Curso Completo de Ruby on Rails"
---

<div class="hero-section">
  <h1>🚀 Curso Completo de Ruby on Rails</h1>
  <p class="lead">Domina Ruby on Rails desde cero hasta aplicaciones profesionales</p>
  <p class="subtitle">8 módulos • 16 semanas • Enfoque práctico para soporte de aplicaciones</p>
</div>

## 🎯 ¿Qué aprenderás?

Este curso está diseñado específicamente para profesionales que necesitan **dar soporte a aplicaciones Ruby on Rails** en entornos empresariales. Te llevará desde los fundamentos hasta el manejo completo de aplicaciones Rails en producción.

### 📚 Estructura del Curso

<div class="modules-grid">
  {% for module in site.data.modules %}
  <div class="module-card">
    <h3>{{ module.title }}</h3>
    <p><strong>Duración:</strong> {{ module.duration }}</p>
    <p>{{ module.description }}</p>
    <a href="{{ module.url }}" class="btn btn-primary">Ver Módulo</a>
  </div>
  {% endfor %}
</div>

## 🎯 Metodología

- **Enfoque Práctico**: Cada módulo incluye ejercicios y proyectos reales
- **Progresión Gradual**: De conceptos básicos a implementaciones avanzadas
- **Casos Reales**: Ejemplos basados en situaciones de soporte empresarial
- **Código Profesional**: Variables en inglés, comentarios en español

## 🚀 Módulos del Curso

### 📖 **Módulos 1-2: Fundamentos de Programación** (Semanas 1-4)
**Objetivo**: Establecer bases sólidas en programación con Ruby
- Variables, tipos de datos y operadores
- Estructuras de datos básicas
- Interpolación de strings y conversión de tipos
- **Proyecto**: Calculadora Personal

[👉 Ir al Módulo 1-2](./curso-ruby-rails/modulo-01-02-fundamentos/)

---

### 🔄 **Módulos 3-4: Estructuras de Control** (Semanas 5-8)
**Objetivo**: Dominar el flujo de control y lógica de programación
- Condicionales (if/else, case/when)
- Bucles (while, for, iteradores)
- Arrays y manipulación de colecciones
- **Proyecto**: Juego de Adivinanza de Números

[👉 Ir al Módulo 3-4](./curso-ruby-rails/modulo-03-04-estructuras-control/)

---

### ⚙️ **Módulos 5-6: Funciones y Métodos** (Semanas 9-10)
**Objetivo**: Crear código reutilizable y modular
- Definición y llamada de métodos
- Parámetros y valores de retorno
- Scope y visibilidad
- **Proyecto**: Sistema de Inventario

[👉 Ir al Módulo 5-6](./curso-ruby-rails/modulo-05-06-metodos/)

---

### 🏗️ **Módulos 7-8: Programación Orientada a Objetos** (Semanas 11-12)
**Objetivo**: Diseñar aplicaciones usando POO
- Clases, objetos y atributos
- Herencia y polimorfismo
- Encapsulación y abstracción
- **Proyecto**: Sistema de Gestión Escolar

[👉 Ir al Módulo 7-8](./curso-ruby-rails/modulo-07-08-poo/)

---

### 💎 **Módulos 9-10: Ruby Avanzado** (Semanas 13-14)
**Objetivo**: Técnicas avanzadas de Ruby para aplicaciones complejas
- Manejo de archivos y excepciones
- Metaprogramación básica
- Gemas y bundler
- **Proyecto**: Analizador de Logs

[👉 Ir al Módulo 9-10](./curso-ruby-rails/modulo-09-10-ruby-avanzado/)

---

### 🌐 **Módulos 11-12: Introducción a Rails** (Semanas 15-16)
**Objetivo**: Crear y mantener aplicaciones web con Rails
- Arquitectura MVC
- Modelos, vistas y controladores
- Base de datos con Active Record
- **Proyecto**: Blog Personal

[👉 Ir al Módulo 11-12](./curso-ruby-rails/modulo-11-12-rails-intro/)

---

### 🔧 **Módulos 13-14: Rails para Soporte** (Semanas 17-18)
**Objetivo**: Herramientas específicas para dar soporte a aplicaciones Rails
- Debugging y troubleshooting
- Logs y monitoreo
- Console y tareas rake
- **Proyecto**: Dashboard de Soporte

[👉 Ir al Módulo 13-14](./curso-ruby-rails/modulo-13-14-rails-soporte/)

---

### 🚀 **Módulos 15-16: Despliegue y Producción** (Semanas 19-20)
**Objetivo**: Gestionar aplicaciones Rails en producción
- Configuración de servidores
- Deployment y CI/CD
- Monitoring y performance
- **Proyecto**: Aplicación en Producción

[👉 Ir al Módulo 15-16](./curso-ruby-rails/modulo-15-16-produccion/)

---

## 🎓 Al Finalizar el Curso

Tendrás las habilidades para:
- ✅ Dar soporte técnico a aplicaciones Rails
- ✅ Debuggear y resolver problemas comunes
- ✅ Entender y modificar código Rails existente
- ✅ Implementar nuevas funcionalidades
- ✅ Gestionar aplicaciones en producción

## 🤝 Contribuir

Este curso está en constante evolución. Si encuentras algún error o tienes sugerencias:

1. Abre un [issue](https://github.com/enriquegonzalez/ror-course/issues)
2. Envía un [pull request](https://github.com/enriquegonzalez/ror-course/pulls)
3. Contacta directamente

---

<div class="cta-section">
  <h2>🚀 ¡Comienza Ahora!</h2>
  <p>Inicia tu journey como desarrollador Rails profesional</p>
  <a href="./curso-ruby-rails/modulo-01-02-fundamentos/" class="btn btn-lg btn-success">Comenzar Módulo 1</a>
</div>

<style>
.hero-section {
  text-align: center;
  padding: 2rem 0;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  margin: -2rem -2rem 2rem -2rem;
  padding: 3rem 2rem;
}

.lead {
  font-size: 1.25rem;
  font-weight: 300;
}

.subtitle {
  font-size: 1rem;
  opacity: 0.9;
}

.modules-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
  gap: 1.5rem;
  margin: 2rem 0;
}

.module-card {
  border: 1px solid #e1e4e8;
  border-radius: 8px;
  padding: 1.5rem;
  background: #f8f9fa;
}

.btn {
  display: inline-block;
  padding: 0.5rem 1rem;
  background: #007bff;
  color: white;
  text-decoration: none;
  border-radius: 4px;
  transition: background 0.3s;
}

.btn:hover {
  background: #0056b3;
  color: white;
  text-decoration: none;
}

.btn-primary {
  background: #007bff;
}

.btn-success {
  background: #28a745;
}

.btn-lg {
  padding: 0.75rem 1.5rem;
  font-size: 1.125rem;
}

.cta-section {
  text-align: center;
  padding: 2rem;
  background: #f8f9fa;
  border-radius: 8px;
  margin: 2rem 0;
}
</style>