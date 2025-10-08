# Módulo 11-12: Introducción a Ruby on Rails

## Duración: Semanas 11 y 12

### Objetivos del Módulo

- Entender qué es Ruby on Rails y por qué es importante
- Conocer el patrón MVC (Modelo-Vista-Controlador)
- Crear una aplicación Rails básica
- Configurar rutas, controladores y vistas
- Conectar con bases de datos usando ActiveRecord

## Contenido Teórico

### 1. ¿Qué es Ruby on Rails?

Ruby on Rails (o simplemente Rails) es un framework web escrito en Ruby que sigue el patrón MVC. Fue creado para hacer el desarrollo web más rápido y eficiente.

**Principios de Rails:**
- **DRY (Don't Repeat Yourself)**: No repetir código
- **Convention over Configuration**: Convenciones sobre configuración
- **RESTful Design**: Arquitectura REST para APIs

### 2. Instalación de Rails

```bash
# Instalar Rails
gem install rails

# Verificar instalación
rails --version

# Crear nueva aplicación
rails new mi_app
cd mi_app

# Iniciar servidor
rails server
```

### 3. Estructura de una aplicación Rails

```
mi_app/
├── app/
│   ├── controllers/     # Controladores
│   ├── models/         # Modelos
│   ├── views/          # Vistas
│   └── assets/         # CSS, JS, imágenes
├── config/
│   ├── routes.rb       # Configuración de rutas
│   └── database.yml    # Configuración de BD
├── db/
│   └── migrate/        # Migraciones de BD
├── Gemfile             # Dependencias
└── public/             # Archivos estáticos
```

### 4. Patrón MVC en Rails

#### Modelo (Model)
Representa los datos y la lógica de negocio:

```ruby
# app/models/producto.rb
class Producto < ApplicationRecord
  validates :nombre, presence: true
  validates :precio, presence: true, numericality: { greater_than: 0 }
  
  def precio_con_iva
    precio * 1.21
  end
end
```

#### Vista (View)
Presenta la información al usuario:

```erb
<!-- app/views/productos/index.html.erb -->
<h1>Lista de Productos</h1>

<% @productos.each do |producto| %>
  <div class="producto">
    <h3><%= producto.nombre %></h3>
    <p>Precio: €<%= producto.precio %></p>
    <p>Con IVA: €<%= producto.precio_con_iva %></p>
  </div>
<% end %>
```

#### Controlador (Controller)
Maneja las peticiones y coordina modelo y vista:

```ruby
# app/controllers/productos_controller.rb
class ProductosController < ApplicationController
  def index
    @productos = Producto.all
  end
  
  def show
    @producto = Producto.find(params[:id])
  end
  
  def new
    @producto = Producto.new
  end
  
  def create
    @producto = Producto.new(producto_params)
    
    if @producto.save
      redirect_to @producto, notice: 'Producto creado exitosamente.'
    else
      render :new
    end
  end
  
  private
  
  def producto_params
    params.require(:producto).permit(:nombre, :precio, :descripcion)
  end
end
```

### 5. Rutas en Rails

```ruby
# config/routes.rb
Rails.application.routes.draw do
  root 'home#index'
  
  # Rutas RESTful completas
  resources :productos
  
  # Rutas personalizadas
  get 'acerca', to: 'pages#about'
  post 'contacto', to: 'pages#contact'
  
  # Rutas anidadas
  resources :categorias do
    resources :productos, only: [:index, :show]
  end
end
```

### 6. ActiveRecord (Modelos)

ActiveRecord es el ORM (Object-Relational Mapping) de Rails:

```ruby
# Migraciones
class CreateProductos < ActiveRecord::Migration[7.0]
  def change
    create_table :productos do |t|
      t.string :nombre, null: false
      t.decimal :precio, precision: 8, scale: 2
      t.text :descripcion
      t.references :categoria, foreign_key: true
      
      t.timestamps
    end
  end
end

# Modelo con relaciones
class Producto < ApplicationRecord
  belongs_to :categoria
  has_many :items_pedido
  has_many :pedidos, through: :items_pedido
  
  validates :nombre, presence: true, length: { minimum: 3 }
  validates :precio, presence: true, numericality: { greater_than: 0 }
  
  scope :caros, -> { where('precio > ?', 100) }
  scope :por_categoria, ->(cat) { where(categoria: cat) }
end
```

### 7. Comandos Útiles de Rails

```bash
# Generar controlador
rails generate controller Productos index show new create

# Generar modelo
rails generate model Producto nombre:string precio:decimal

# Generar scaffold (completo)
rails generate scaffold Producto nombre:string precio:decimal descripcion:text

# Ejecutar migraciones
rails db:migrate

# Rollback migraciones
rails db:rollback

# Consola de Rails
rails console

# Ver rutas
rails routes
```

### 8. Formularios en Rails

```erb
<!-- app/views/productos/_form.html.erb -->
<%= form_with model: @producto, local: true do |form| %>
  <% if @producto.errors.any? %>
    <div id="error_explanation">
      <h2><%= pluralize(@producto.errors.count, "error") %> impidieron guardar:</h2>
      <ul>
        <% @producto.errors.full_messages.each do |message| %>
          <li><%= message %></li>
        <% end %>
      </ul>
    </div>
  <% end %>

  <div class="field">
    <%= form.label :nombre %>
    <%= form.text_field :nombre %>
  </div>

  <div class="field">
    <%= form.label :precio %>
    <%= form.number_field :precio, step: :any %>
  </div>

  <div class="field">
    <%= form.label :descripcion %>
    <%= form.text_area :descripcion %>
  </div>

  <div class="actions">
    <%= form.submit %>
  </div>
<% end %>
```

### 9. Helpers en Rails

```ruby
# app/helpers/application_helper.rb
module ApplicationHelper
  def formatear_precio(precio)
    number_to_currency(precio, unit: "€", separator: ",", delimiter: ".")
  end
  
  def fecha_bonita(fecha)
    fecha.strftime("%d de %B de %Y")
  end
  
  def estado_producto(producto)
    if producto.stock > 10
      content_tag :span, "En stock", class: "badge badge-success"
    elsif producto.stock > 0
      content_tag :span, "Poco stock", class: "badge badge-warning"
    else
      content_tag :span, "Agotado", class: "badge badge-danger"
    end
  end
end
```

### 10. Testing Básico

```ruby
# test/models/producto_test.rb
require 'test_helper'

class ProductoTest < ActiveSupport::TestCase
  test "debe tener nombre" do
    producto = Producto.new(precio: 10.0)
    assert_not producto.valid?
    assert_includes producto.errors[:nombre], "can't be blank"
  end
  
  test "precio debe ser positivo" do
    producto = Producto.new(nombre: "Test", precio: -5)
    assert_not producto.valid?
    assert_includes producto.errors[:precio], "must be greater than 0"
  end
  
  test "calcular precio con IVA" do
    producto = Producto.new(nombre: "Test", precio: 100)
    assert_equal 121.0, producto.precio_con_iva
  end
end
```

## Ejercicios Prácticos

Ve al archivo `ejercicios.md` para ejercicios paso a paso.

## Proyecto del Módulo

Ve al archivo `proyecto_blog_rails.md` para completar el proyecto final.