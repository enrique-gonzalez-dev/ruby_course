# Módulo 7-8: Programación Orientada a Objetos (Básica)

## Duración: Semanas 7 y 8

### Objetivos del Módulo

- Entender los conceptos fundamentales de la POO
- Aprender a crear y usar clases y objetos
- Dominar atributos, métodos de instancia y de clase
- Practicar encapsulación y abstracción

## Contenido Teórico

### 1. ¿Qué es la Programación Orientada a Objetos?

La POO es un paradigma de programación que organiza el código en "objetos" - entidades que combinan datos (atributos) y comportamientos (métodos).

**Conceptos clave:**
- **Clase**: Plantilla o molde para crear objetos
- **Objeto**: Instancia de una clase
- **Atributo**: Característica o propiedad del objeto
- **Método**: Acción que puede realizar el objeto

### 2. Definir una Clase Básica

```ruby
class Persona
  def initialize(nombre, edad)
    @nombre = nombre  # Variable de instancia
    @edad = edad
  end
  
  def saludar
    "Hola, soy #{@nombre} y tengo #{@edad} años"
  end
  
  def cumplir_anos
    @edad += 1
    "¡Feliz cumpleaños! Ahora tengo #{@edad} años"
  end
end

# Crear objetos (instancias)
persona1 = Persona.new("Ana", 25)
persona2 = Persona.new("Luis", 30)

puts persona1.saludar
puts persona2.cumplir_anos
```

### 3. Atributos: attr_reader, attr_writer, attr_accessor

```ruby
class Producto
  # Solo lectura
  attr_reader :id, :nombre
  
  # Solo escritura
  attr_writer :precio
  
  # Lectura y escritura
  attr_accessor :categoria, :stock
  
  def initialize(id, nombre, precio)
    @id = id
    @nombre = nombre
    @precio = precio
    @categoria = "Sin categoría"
    @stock = 0
  end
  
  def precio
    @precio
  end
  
  def precio_con_iva
    @precio * 1.21
  end
end

producto = Producto.new(1, "Laptop", 999.99)
puts producto.nombre        # Solo lectura
producto.categoria = "Tecnología"  # Lectura y escritura
producto.precio = 899.99    # Solo escritura
```

### 4. Métodos de Clase vs Métodos de Instancia

```ruby
class Contador
  @@total_contadores = 0  # Variable de clase
  
  def initialize(valor_inicial = 0)
    @valor = valor_inicial
    @@total_contadores += 1
  end
  
  # Método de instancia
  def incrementar
    @valor += 1
  end
  
  def valor
    @valor
  end
  
  # Método de clase
  def self.total_contadores
    @@total_contadores
  end
  
  def self.reset_global
    @@total_contadores = 0
  end
end

contador1 = Contador.new(5)
contador2 = Contador.new(10)

puts contador1.valor              # 5
puts Contador.total_contadores    # 2
```

### 5. Encapsulación y Métodos Privados

```ruby
class CuentaBancaria
  attr_reader :numero_cuenta, :titular
  
  def initialize(numero_cuenta, titular, saldo_inicial = 0)
    @numero_cuenta = numero_cuenta
    @titular = titular
    @saldo = saldo_inicial
  end
  
  def consultar_saldo
    @saldo
  end
  
  def depositar(cantidad)
    if cantidad > 0
      @saldo += cantidad
      "Depósito exitoso. Nuevo saldo: #{@saldo}"
    else
      "La cantidad debe ser positiva"
    end
  end
  
  def retirar(cantidad)
    if cantidad > 0 && cantidad <= @saldo
      @saldo -= cantidad
      "Retiro exitoso. Nuevo saldo: #{@saldo}"
    else
      "Fondos insuficientes o cantidad inválida"
    end
  end
  
  private
  
  def validar_cantidad(cantidad)
    cantidad > 0
  end
end
```

### 6. Constantes en Clases

```ruby
class Calculadora
  PI = 3.14159
  E = 2.71828
  
  def self.area_circulo(radio)
    PI * radio ** 2
  end
  
  def self.circunferencia(radio)
    2 * PI * radio
  end
end

puts Calculadora::PI
puts Calculadora.area_circulo(5)
```

### 7. Ejemplo Completo: Sistema de Biblioteca

```ruby
class Libro
  attr_reader :isbn, :titulo, :autor
  attr_accessor :disponible
  
  def initialize(isbn, titulo, autor)
    @isbn = isbn
    @titulo = titulo
    @autor = autor
    @disponible = true
  end
  
  def to_s
    "#{@titulo} por #{@autor} (ISBN: #{@isbn})"
  end
  
  def prestar
    if @disponible
      @disponible = false
      "Libro prestado exitosamente"
    else
      "El libro no está disponible"
    end
  end
  
  def devolver
    @disponible = true
    "Libro devuelto exitosamente"
  end
end

class Biblioteca
  def initialize(nombre)
    @nombre = nombre
    @libros = []
  end
  
  def agregar_libro(libro)
    @libros << libro
    "Libro agregado a la biblioteca"
  end
  
  def buscar_por_titulo(titulo)
    @libros.select { |libro| libro.titulo.downcase.include?(titulo.downcase) }
  end
  
  def libros_disponibles
    @libros.select { |libro| libro.disponible }
  end
  
  def total_libros
    @libros.length
  end
end
```

## Ejercicios Prácticos

Ve al archivo `ejercicios.rb` para practicar los conceptos aprendidos.

## Proyecto del Módulo

Ve al archivo `proyecto_tienda_online.rb` para completar el proyecto de este módulo.