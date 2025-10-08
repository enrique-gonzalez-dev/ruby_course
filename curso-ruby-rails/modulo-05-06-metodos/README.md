---
layout: modulo
title: "Módulo 5-6: Funciones y Métodos"
description: "Crear código reutilizable y modular"
duration: "2 semanas"
level: "Intermedio"
progress: 37
previous_module:
  title: "Módulo 3-4: Estructuras de Control"
  url: "/ruby_course/curso-ruby-rails/modulo-03-04-estructuras-control/"
next_module:
  title: "Módulo 7-8: POO"
  url: "/ruby_course/curso-ruby-rails/modulo-07-08-poo/"
---

# ⚙️ Módulo 5-6: Funciones y Métodos

## Duración: Semanas 5 y 6

### Objetivos del Módulo

- Entender qué son los métodos y por qué son importantes
- Aprender a definir métodos con y sin parámetros
- Dominar el concepto de scope (alcance) de variables
- Trabajar con blocks, procs y lambdas
- Crear código reutilizable y modular

## Contenido Teórico

### 1. ¿Qué son los Métodos?

Los métodos son bloques de código reutilizable que realizan una tarea específica. Nos permiten:
- Evitar repetir código
- Organizar mejor nuestros programas
- Hacer el código más legible y mantenible

### 2. Definición Básica de Métodos

```ruby
# Método sin parámetros
def saludar
  puts "¡Hola!"
end

# Llamar al método
saludar  # Output: ¡Hola!

# Método con parámetros
def saludar_persona(nombre)
  puts "¡Hola #{nombre}!"
end

saludar_persona("Ana")  # Output: ¡Hola Ana!
```

### 3. Métodos con Valores de Retorno

```ruby
# Ruby devuelve automáticamente la última expresión
def sumar(a, b)
  a + b
end

resultado = sumar(5, 3)
puts resultado  # Output: 8

# Return explícito
def es_par(numero)
  return true if numero % 2 == 0
  false
end

puts es_par(4)  # Output: true
puts es_par(5)  # Output: false
```

### 4. Parámetros y Argumentos

#### Parámetros Obligatorios
```ruby
def presentar(nombre, edad)
  "Me llamo #{nombre} y tengo #{edad} años"
end

puts presentar("Luis", 25)
```

#### Parámetros Opcionales (con valores por defecto)
```ruby
def saludar(nombre, saludo = "Hola")
  "#{saludo}, #{nombre}!"
end

puts saludar("María")                    # "Hola, María!"
puts saludar("María", "Buenos días")     # "Buenos días, María!"
```

#### Parámetros con Nombre (keyword arguments)
```ruby
def crear_usuario(nombre:, edad:, ciudad: "No especificada")
  "Usuario: #{nombre}, #{edad} años, vive en #{ciudad}"
end

puts crear_usuario(nombre: "Ana", edad: 30)
puts crear_usuario(nombre: "Luis", edad: 25, ciudad: "Madrid")
```

#### Número Variable de Parámetros (splat operator)
```ruby
def sumar_todos(*numeros)
  numeros.sum
end

puts sumar_todos(1, 2, 3)        # 6
puts sumar_todos(1, 2, 3, 4, 5)  # 15

# Con argumentos con nombre
def procesar_datos(accion, **opciones)
  puts "Acción: #{accion}"
  opciones.each { |clave, valor| puts "#{clave}: #{valor}" }
end

procesar_datos("guardar", formato: "json", compresion: true)
```

### 5. Scope (Alcance) de Variables

#### Variables Locales
```ruby
def metodo_ejemplo
  variable_local = "Solo existe aquí"
  puts variable_local
end

metodo_ejemplo
# puts variable_local  # Error: variable no definida
```

#### Variables de Instancia
```ruby
@variable_instancia = "Disponible en toda la instancia"

def mostrar_variable
  puts @variable_instancia
end

mostrar_variable  # Output: Disponible en toda la instancia
```

#### Variables Globales
```ruby
$variable_global = "Disponible en todo el programa"

def mostrar_global
  puts $variable_global
end

mostrar_global  # Output: Disponible en todo el programa
```

### 6. Blocks (Bloques)

Los blocks son fragmentos de código que se pueden pasar a métodos:

```ruby
# Block con each
[1, 2, 3].each { |numero| puts numero * 2 }

# Block multilinea
[1, 2, 3].each do |numero|
  cuadrado = numero ** 2
  puts "#{numero} al cuadrado es #{cuadrado}"
end

# Métodos que reciben blocks
def ejecutar_tres_veces
  yield if block_given?
  yield if block_given?
  yield if block_given?
end

ejecutar_tres_veces { puts "¡Hola!" }
```

#### Métodos que usan blocks
```ruby
def procesar_numeros(numeros)
  resultado = []
  numeros.each do |numero|
    resultado << yield(numero) if block_given?
  end
  resultado
end

numeros = [1, 2, 3, 4, 5]
cuadrados = procesar_numeros(numeros) { |n| n ** 2 }
puts cuadrados  # [1, 4, 9, 16, 25]
```

### 7. Procs y Lambdas

#### Procs
```ruby
# Crear un proc
mi_proc = Proc.new { |x| x * 2 }

# Usar el proc
puts mi_proc.call(5)  # 10

# Pasar proc a un método
numeros = [1, 2, 3, 4, 5]
resultado = numeros.map(&mi_proc)
puts resultado  # [2, 4, 6, 8, 10]
```

#### Lambdas
```ruby
# Crear un lambda
mi_lambda = lambda { |x| x * 3 }
# o usando la sintaxis corta
mi_lambda = ->(x) { x * 3 }

puts mi_lambda.call(4)  # 12

# Los lambdas son más estrictos con argumentos
sumar = ->(a, b) { a + b }
puts sumar.call(2, 3)  # 5
```

#### Diferencias entre Procs y Lambdas
```ruby
# Lambdas verifican el número de argumentos
mi_lambda = ->(x, y) { x + y }
# mi_lambda.call(1)  # Error: argumentos incorrectos

# Procs son más flexibles
mi_proc = Proc.new { |x, y| (x || 0) + (y || 0) }
puts mi_proc.call(1)  # 1 (y es nil, se convierte a 0)
```

### 8. Métodos Útiles de Ruby

#### Métodos de Enumerable
```ruby
numeros = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

# select - filtrar elementos
pares = numeros.select { |n| n.even? }
puts pares  # [2, 4, 6, 8, 10]

# map - transformar elementos
cuadrados = numeros.map { |n| n ** 2 }
puts cuadrados  # [1, 4, 9, 16, 25, 36, 49, 64, 81, 100]

# reduce - combinar elementos
suma = numeros.reduce(0) { |acumulado, n| acumulado + n }
puts suma  # 55

# find - encontrar primer elemento que cumple condición
primer_mayor_5 = numeros.find { |n| n > 5 }
puts primer_mayor_5  # 6
```

### 9. Métodos Predicate (Predicado)

Por convención, los métodos que devuelven true/false terminan en `?`:

```ruby
def positivo?(numero)
  numero > 0
end

def vacio?(array)
  array.empty?
end

puts positivo?(5)     # true
puts positivo?(-3)    # false
puts vacio?([])       # true
puts vacio?([1, 2])   # false
```

### 10. Métodos de Bang (!)

Los métodos que terminan en `!` suelen modificar el objeto original:

```ruby
def mayusculas!(texto)
  texto.upcase!
end

nombre = "juan"
mayusculas!(nombre)
puts nombre  # "JUAN" (modificado)

# Comparar con versión sin !
def mayusculas(texto)
  texto.upcase
end

nombre2 = "ana"
resultado = mayusculas(nombre2)
puts nombre2    # "ana" (sin cambios)
puts resultado  # "ANA" (nuevo string)
```

## Ejercicios Prácticos

Ve al archivo `ejercicios.rb` para practicar los conceptos aprendidos.

## Proyecto del Módulo

Ve al archivo `proyecto_sistema_inventario.rb` para completar el proyecto de este módulo.