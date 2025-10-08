---
layout: modulo
title: "Módulo 3-4: Estructuras de Control"
description: "Domina el flujo de control y lógica de programación"
duration: "4 semanas"
level: "Principiante-Intermedio"
progress: 25
previous_module:
  title: "Módulo 1-2: Fundamentos"
  url: "/ruby_course/curso-ruby-rails/modulo-01-02-fundamentos/"
next_module:
  title: "Módulo 5-6: Métodos"
  url: "/ruby_course/curso-ruby-rails/modulo-05-06-metodos/"
---

# 🔄 Módulo 3-4: Estructuras de Control

## Duración: Semanas 3 y 4

### Objetivos del Módulo

- Entender y usar condicionales (if, unless, case)
- Dominar los diferentes tipos de bucles (for, while, until)
- Practicar con iteradores y blocks
- Controlar el flujo de ejecución de programas

## Contenido Teórico

### 1. Condicionales

Las estructuras condicionales nos permiten ejecutar código diferente basado en ciertas condiciones.

#### if / elsif / else

```ruby
edad = 18

if edad >= 18
  puts "Eres mayor de edad"
elsif edad >= 13
  puts "Eres adolescente"
else
  puts "Eres un niño"
end
```

#### unless (si no)

```ruby
llueve = false

unless llueve
  puts "Vamos al parque"
else
  puts "Nos quedamos en casa"
end
```

#### Modificadores de línea

```ruby
puts "Hace calor" if temperatura > 30
puts "No llueve" unless llueve
```

#### case / when

```ruby
dia_semana = "lunes"

case dia_semana
when "lunes", "martes", "miércoles", "jueves", "viernes"
  puts "Es día laboral"
when "sábado", "domingo"
  puts "Es fin de semana"
else
  puts "Día no válido"
end
```

### 2. Operadores Ternarios

Una forma corta de escribir if/else:

```ruby
edad = 20
mensaje = edad >= 18 ? "Mayor de edad" : "Menor de edad"
puts mensaje
```

### 3. Bucles

Los bucles nos permiten repetir código múltiples veces.

#### while (mientras)

```ruby
contador = 1

while contador <= 5
  puts "Número: #{contador}"
  contador += 1  # contador = contador + 1
end
```

#### until (hasta que)

```ruby
numero = 1

until numero > 5
  puts "Número: #{numero}"
  numero += 1
end
```

#### for

```ruby
for i in 1..5
  puts "Iteración: #{i}"
end

# Con arrays
nombres = ["Ana", "Luis", "Carmen"]
for nombre in nombres
  puts "Hola #{nombre}"
end
```

### 4. Iteradores

Los iteradores son la forma más "Ruby" de trabajar con bucles.

#### times

```ruby
5.times do |i|
  puts "Iteración número #{i}"
end

# Versión corta para una línea
3.times { |i| puts "Número #{i}" }
```

#### each

```ruby
# Con arrays
frutas = ["manzana", "banana", "naranja"]
frutas.each do |fruta|
  puts "Me gusta la #{fruta}"
end

# Con rangos
(1..3).each { |num| puts "Número #{num}" }
```

#### each_with_index

```ruby
colores = ["rojo", "verde", "azul"]
colores.each_with_index do |color, indice|
  puts "#{indice}: #{color}"
end
```

#### upto / downto

```ruby
1.upto(5) { |i| puts "Subiendo: #{i}" }
5.downto(1) { |i| puts "Bajando: #{i}" }
```

#### step

```ruby
0.step(10, 2) { |i| puts "Par: #{i}" }  # 0, 2, 4, 6, 8, 10
```

### 5. Control de Flujo

#### break (salir del bucle)

```ruby
10.times do |i|
  break if i == 5
  puts i
end
# Imprime: 0, 1, 2, 3, 4
```

#### next (saltar a la siguiente iteración)

```ruby
10.times do |i|
  next if i.even?  # Saltar números pares
  puts i
end
# Imprime: 1, 3, 5, 7, 9
```

### 6. Ranges (Rangos)

```ruby
# Rango inclusivo
(1..5).each { |i| puts i }  # 1, 2, 3, 4, 5

# Rango exclusivo
(1...5).each { |i| puts i }  # 1, 2, 3, 4

# Verificar si un valor está en el rango
puts (1..10).include?(5)  # true
puts (1..10).cover?(15)   # false
```

### 7. Arrays Básicos

Para trabajar mejor con iteradores:

```ruby
# Crear arrays
numeros = [1, 2, 3, 4, 5]
nombres = ["Ana", "Luis", "Carmen"]
mixto = [1, "hola", true, 3.14]

# Acceso a elementos
puts numeros[0]    # Primer elemento: 1
puts numeros[-1]   # Último elemento: 5
puts numeros[1..3] # Elementos del índice 1 al 3

# Métodos útiles
puts numeros.length  # Tamaño del array
puts numeros.empty?  # ¿Está vacío?
puts numeros.include?(3)  # ¿Contiene el 3?
```

## Ejercicios Prácticos

Ve al archivo `ejercicios.rb` para practicar los conceptos aprendidos.

## Proyecto del Módulo

Ve al archivo `proyecto_juego_adivinanza.rb` para completar el proyecto de este módulo.