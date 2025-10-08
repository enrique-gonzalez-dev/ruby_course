# Ejercicios Prácticos - Módulo 11-12: Ruby on Rails

## Preparación

Antes de comenzar, asegúrate de tener Rails instalado:

```bash
gem install rails
rails --version
```

## Ejercicio 1: Primera aplicación Rails

### Paso 1: Crear la aplicación
```bash
rails new blog_ejercicio
cd blog_ejercicio
```

### Paso 2: Generar el controlador principal
```bash
rails generate controller Home index
```

### Paso 3: Configurar la ruta principal
Edita `config/routes.rb`:
```ruby
Rails.application.routes.draw do
  root 'home#index'
  get 'home/index'
end
```

### Paso 4: Editar la vista
Edita `app/views/home/index.html.erb`:
```erb
<h1>¡Bienvenido a mi Blog!</h1>
<p>Esta es mi primera aplicación Rails.</p>
<p>Fecha actual: <%= Date.current.strftime("%d de %B de %Y") %></p>
```

### Paso 5: Iniciar el servidor
```bash
rails server
```

Visita http://localhost:3000

## Ejercicio 2: Crear modelo Article

### Paso 1: Generar el modelo
```bash
rails generate model Article title:string content:text author:string published:boolean
```

### Paso 2: Ejecutar la migración
```bash
rails db:migrate
```

### Paso 3: Probar en la consola
```bash
rails console
```

```ruby
# Crear artículos
article1 = Article.create(title: "Mi primer artículo", content: "Este es el contenido...", author: "Juan", published: true)
article2 = Article.create(title: "Segundo artículo", content: "Más contenido aquí...", author: "Ana", published: false)

# Consultar
Article.all
Article.where(published: true)
Article.find_by(author: "Juan")
```

## Ejercicio 3: Controlador Articles con CRUD

### Paso 1: Generar controlador
```bash
rails generate controller Articles index show new create edit update destroy
```

### Paso 2: Configurar rutas
Edita `config/routes.rb`:
```ruby
Rails.application.routes.draw do
  root 'home#index'
  resources :articles
end
```

### Paso 3: Implementar el controlador
Edita `app/controllers/articles_controller.rb`:
```ruby
class ArticlesController < ApplicationController
  before_action :find_article, only: [:show, :edit, :update, :destroy]
  
  def index
    @articles = Article.where(published: true)
  end
  
  def show
  end
  
  def new
    @article = Article.new
  end
  
  def create
    @article = Article.new(article_params)
    
    if @article.save
      redirect_to @article, notice: 'Artículo creado exitosamente.'
    else
      render :new
    end
  end
  
  def edit
  end
  
  def update
    if @article.update(article_params)
      redirect_to @article, notice: 'Artículo actualizado exitosamente.'
    else
      render :edit
    end
  end
  
  def destroy
    @article.destroy
    redirect_to articles_path, notice: 'Artículo eliminado.'
  end
  
  private
  
  def find_article
    @article = Article.find(params[:id])
  end
  
  def article_params
    params.require(:article).permit(:title, :content, :author, :published)
  end
end
```

## Ejercicio 4: Crear las vistas

### Vista Index
`app/views/articles/index.html.erb`:
```erb
<h1>Todos los Artículos</h1>

<%= link_to 'Nuevo Artículo', new_article_path, class: 'btn btn-primary' %>

<div class="articles">
  <% @articles.each do |article| %>
    <div class="article-preview">
      <h3><%= link_to article.title, article %></h3>
      <p>Por: <%= article.author %></p>
      <p><%= truncate(article.content, length: 150) %></p>
      <hr>
    </div>
  <% end %>
</div>
```

### Vista Show
`app/views/articles/show.html.erb`:
```erb
<h1><%= @article.title %></h1>
<p><strong>Autor:</strong> <%= @article.author %></p>
<p><strong>Publicado:</strong> <%= @article.published? ? 'Sí' : 'No' %></p>

<div class="content">
  <%= simple_format(@article.content) %>
</div>

<div class="actions">
  <%= link_to 'Editar', edit_article_path(@article), class: 'btn btn-primary' %>
  <%= link_to 'Eliminar', @article, method: :delete, 
              confirm: '¿Estás seguro?', class: 'btn btn-danger' %>
  <%= link_to 'Volver', articles_path, class: 'btn btn-secondary' %>
</div>
```

### Formulario compartido
`app/views/articles/_form.html.erb`:
```erb
<%= form_with model: @article, local: true do |form| %>
  <% if @article.errors.any? %>
    <div class="alert alert-danger">
      <h4><%= pluralize(@article.errors.count, "error") %> impidieron guardar:</h4>
      <ul>
        <% @article.errors.full_messages.each do |message| %>
          <li><%= message %></li>
        <% end %>
      </ul>
    </div>
  <% end %>

  <div class="form-group">
    <%= form.label :title, 'Título' %>
    <%= form.text_field :title, class: 'form-control' %>
  </div>

  <div class="form-group">
    <%= form.label :author, 'Autor' %>
    <%= form.text_field :author, class: 'form-control' %>
  </div>

  <div class="form-group">
    <%= form.label :content, 'Contenido' %>
    <%= form.text_area :content, rows: 10, class: 'form-control' %>
  </div>

  <div class="form-check">
    <%= form.check_box :published, class: 'form-check-input' %>
    <%= form.label :published, 'Publicado', class: 'form-check-label' %>
  </div>

  <div class="actions">
    <%= form.submit 'Guardar', class: 'btn btn-primary' %>
    <%= link_to 'Cancelar', articles_path, class: 'btn btn-secondary' %>
  </div>
<% end %>
```

### Vista New
`app/views/articles/new.html.erb`:
```erb
<h1>Nuevo Artículo</h1>

<%= render 'form' %>
```

### Vista Edit
`app/views/articles/edit.html.erb`:
```erb
<h1>Editar Artículo</h1>

<%= render 'form' %>
```

## Ejercicio 5: Validaciones en el modelo

Edita `app/models/article.rb`:
```ruby
class Article < ApplicationRecord
  validates :title, presence: true, length: { minimum: 5, maximum: 100 }
  validates :content, presence: true, length: { minimum: 10 }
  validates :author, presence: true, length: { minimum: 2 }
  
  scope :published, -> { where(published: true) }
  scope :drafted, -> { where(published: false) }
  scope :by_author, ->(author) { where(author: author) }
  
  def published?
    published
  end
  
  def word_count
    content.split.length
  end
  
  def reading_time
    (word_count / 200.0).ceil # asumiendo 200 palabras por minuto
  end
end
```

## Ejercicio 6: Helpers personalizados

Edita `app/helpers/articles_helper.rb`:
```ruby
module ArticlesHelper
  def publication_status(article)
    if article.published?
      content_tag :span, 'Publicado', class: 'badge badge-success'
    else
      content_tag :span, 'Borrador', class: 'badge badge-warning'
    end
  end
  
  def reading_time_text(article)
    time = article.reading_time
    "#{time} minuto#{'s' if time != 1} de lectura"
  end
  
  def article_summary(article, length = 150)
    truncate(strip_tags(article.content), length: length)
  end
end
```

## Ejercicio 7: Seeds para datos de prueba

Edita `db/seeds.rb`:
```ruby
# Limpiar datos existentes
Article.destroy_all

# Crear artículos de ejemplo
articles_data = [
  {
    title: "Introducción a Ruby on Rails",
    content: "Ruby on Rails es un framework web potente y elegante. En este artículo exploraremos sus características principales y por qué es tan popular entre los desarrolladores...",
    author: "María González",
    published: true
  },
  {
    title: "Patrones de diseño en Ruby",
    content: "Los patrones de diseño son soluciones reutilizables a problemas comunes en el desarrollo de software. En Ruby, podemos implementar estos patrones de manera elegante...",
    author: "Carlos Ruiz",
    published: true
  },
  {
    title: "Testing en Rails (Borrador)",
    content: "El testing es fundamental en cualquier aplicación Rails. En este artículo veremos cómo escribir tests efectivos...",
    author: "Ana Martín",
    published: false
  }
]

articles_data.each do |article_attrs|
  Article.create!(article_attrs)
end

puts "Se crearon #{Article.count} artículos"
```

Ejecutar seeds:
```bash
rails db:seed
```

## Ejercicio 8: Mejorar el layout principal

Edita `app/views/layouts/application.html.erb`:
```erb
<!DOCTYPE html>
<html>
  <head>
    <title>Mi Blog Rails</title>
    <meta name="viewport" content="width=device-width,initial-scale=1">
    <%= csrf_meta_tags %>
    <%= csp_meta_tag %>
    
    <%= stylesheet_link_tag "application", "data-turbo-track": "reload" %>
    <%= javascript_importmap_tags %>
    
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
  </head>

  <body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
      <div class="container">
        <%= link_to "Mi Blog", root_path, class: "navbar-brand" %>
        
        <div class="navbar-nav">
          <%= link_to "Inicio", root_path, class: "nav-link" %>
          <%= link_to "Artículos", articles_path, class: "nav-link" %>
          <%= link_to "Nuevo Artículo", new_article_path, class: "nav-link" %>
        </div>
      </div>
    </nav>
    
    <div class="container mt-4">
      <% if notice %>
        <div class="alert alert-success alert-dismissible fade show">
          <%= notice %>
          <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
      <% end %>
      
      <% if alert %>
        <div class="alert alert-danger alert-dismissible fade show">
          <%= alert %>
          <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
      <% end %>
      
      <%= yield %>
    </div>
    
    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
  </body>
</html>
```

## Ejercicio 9: Comandos útiles para probar

```bash
# Ver todas las rutas
rails routes

# Abrir consola Rails
rails console

# En la consola, probar:
Article.all
Article.published
Article.create(title: "Test", content: "Contenido de prueba", author: "Test User", published: true)

# Verificar migraciones
rails db:migrate:status

# Crear nueva migración
rails generate migration AddSlugToArticles slug:string

# Rollback si es necesario
rails db:rollback
```

## Ejercicio 10: Testing básico

Crea `test/models/article_test.rb`:
```ruby
require 'test_helper'

class ArticleTest < ActiveSupport::TestCase
  test "should not save article without title" do
    article = Article.new(content: "Test content", author: "Test Author")
    assert_not article.save
  end
  
  test "should save valid article" do
    article = Article.new(
      title: "Test Title", 
      content: "This is test content for the article", 
      author: "Test Author",
      published: true
    )
    assert article.save
  end
  
  test "title should be at least 5 characters" do
    article = Article.new(
      title: "Test", 
      content: "This is test content", 
      author: "Test Author"
    )
    assert_not article.valid?
    assert_includes article.errors[:title], "is too short (minimum is 5 characters)"
  end
end
```

Ejecutar tests:
```bash
rails test
```

¡Felicidades! Has completado los ejercicios básicos de Ruby on Rails. Ahora tienes una aplicación de blog funcional con CRUD completo.