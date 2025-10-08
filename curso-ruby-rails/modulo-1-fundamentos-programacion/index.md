# Módulo 1: Fundamentos de Programación

## Duración: Semanas 1 y 2

### Objetivos del Módulo

- Comprender la **lógica de programación** y desarrollar **pensamiento computacional**
- Entender qué es la programación y cómo resolver problemas con código
- Aprender los conceptos básicos: variables (variables), tipos de datos (data types) y operadores (operators)
- Practicar con estructuras de control básicas (basic control structures)
- Familiarizarse con la consola interactiva de Ruby (IRB)

## Contenido Teórico

### 1. ¿Qué es la Programación?

La **programación** es el proceso de crear instrucciones que una computadora puede ejecutar para resolver problemas o realizar tareas específicas. Es como escribir una receta muy detallada que la computadora puede seguir paso a paso.

**Pensamiento Computacional** incluye:
- **Decomposition** (descomposición): Dividir problemas grandes en partes más pequeñas
- **Pattern Recognition** (reconocimiento de patrones): Identificar similitudes y repeticiones
- **Abstraction** (abstracción): Enfocarse en los detalles importantes
- **Algorithm Design** (diseño de algoritmos): Crear pasos ordenados para resolver problemas

### 2. ¿Por qué Ruby?

Ruby es un lenguaje de programación ideal para empezar porque:
- **Sintaxis legible**: Se parece mucho al inglés natural
- **Flexible**: Permite diferentes estilos de programación
- **Productivo**: Facilita el desarrollo rápido de aplicaciones
- **Comunidad**: Tiene una gran comunidad y muchas **gems** (librerías)

### 3. Variables (Variables)

Las **variables** son contenedores que almacenan información que podemos usar más tarde en nuestro programa.

```ruby
# Declaración de variables (variable declaration)
student_name = "Juan"        # String (cadena de texto)
student_age = 25             # Integer (número entero)
is_active = true             # Boolean (verdadero/falso)
current_grade = 8.5          # Float (número decimal)
```

#### Convenciones de Nomenclatura (Naming Conventions)
- Usar **snake_case** para variables: `my_variable`, `user_name`
- Los nombres deben ser descriptivos: `product_price` en lugar de `p`
- No usar números al inicio: `age1` ✓, `1age` ✗
- Usar inglés para nombres de variables: `name` no `nombre`

### 4. Tipos de Datos (Data Types)

#### String (Cadenas de texto)
```ruby
first_name = "María"
last_name = 'García'
full_message = "Hello, #{first_name}!"  # String interpolation (interpolación)
```

#### Integer (Números enteros)
```ruby
user_age = 30
item_quantity = -5
total_points = 1000
```

#### Float (Números decimales)
```ruby
product_price = 19.99
temperature = -2.5
pi_value = 3.14159
```

#### Boolean (Verdadero/Falso)
```ruby
is_active = true
is_completed = false
```

#### Nil (Valor nulo)
```ruby
empty_value = nil
```

### 5. Operators (Operadores)

#### Arithmetic Operators (Operadores Aritméticos)
```ruby
sum_result = 5 + 3          # 8 - Addition (suma)
difference = 10 - 4         # 6 - Subtraction (resta)
product = 6 * 7             # 42 - Multiplication (multiplicación)
quotient = 15 / 3           # 5 - Division (división)
remainder = 17 % 5          # 2 - Modulo (resto de la división)
power = 2 ** 3              # 8 - Exponentiation (potencia)
```

#### Comparison Operators (Operadores de Comparación)
```ruby
is_equal = 5 == 5           # true - Equal (igual)
not_equal = 5 != 3          # true - Not equal (diferente)
greater_than = 10 > 5       # true - Greater than (mayor que)
less_than = 3 < 8           # true - Less than (menor que)
greater_equal = 5 >= 5      # true - Greater or equal (mayor o igual)
less_equal = 4 <= 6         # true - Less or equal (menor o igual)
```

#### Logical Operators (Operadores Lógicos)
```ruby
and_result = true && false  # false - AND lógico
or_result = true || false   # true - OR lógico
not_result = !true          # false - NOT lógico (negación)
```

### 6. Basic Control Structures (Estructuras de Control Básicas)

#### If Statement (Condicional If)
```ruby
user_age = 18

if user_age >= 18
  puts "You are an adult"      # Eres mayor de edad
elsif user_age >= 13
  puts "You are a teenager"    # Eres adolescente
else
  puts "You are a child"       # Eres un niño
end
```

#### Simple Loops (Bucles Simples)
```ruby
# Times iterator (iterador times)
5.times do |counter|
  puts "Iteration number #{counter + 1}"  # Iteración número
end

# Each iterator con arrays
numbers = [1, 2, 3, 4, 5]
numbers.each do |current_number|
  puts "Current number: #{current_number}"  # Número actual
end
```

### 7. Comments (Comentarios)

```ruby
# Esto es un comentario de línea (single-line comment)

=begin
Esto es un comentario
de múltiples líneas
(multi-line comment)
=end

student_age = 25  # Comentario al final de la línea (end-of-line comment)
```

### 8. Problem Solving with Code (Resolución de Problemas con Código)

#### Algoritmo para calcular el área de un rectángulo:
```ruby
# Step 1: Get the input data (Paso 1: Obtener los datos de entrada)
rectangle_length = 10
rectangle_width = 5

# Step 2: Apply the formula (Paso 2: Aplicar la fórmula)
rectangle_area = rectangle_length * rectangle_width

# Step 3: Show the result (Paso 3: Mostrar el resultado)
puts "Rectangle area: #{rectangle_area} square units"  # Área del rectángulo
```

### 9. Debugging Basics (Fundamentos de Debugging)

```ruby
# Usar puts para inspeccionar variables (Use puts to inspect variables)
user_name = "Ana"
puts "Debug: user_name = #{user_name}"

# Verificar tipos de datos (Check data types)
number_value = 42
puts "Debug: number_value is a #{number_value.class}"

# Inspeccionar el contenido completo (Inspect full content)
data_array = [1, 2, 3]
puts "Debug: data_array content = #{data_array.inspect}"
```

### 10. Ruby Interactive Console (IRB)

IRB (Interactive Ruby) es una consola interactiva perfecta para:
- Probar código rápidamente (test code quickly)
- Experimentar con Ruby (experiment with Ruby)
- Hacer cálculos (perform calculations)
- Aprender nuevos conceptos (learn new concepts)

```ruby
# Ejemplos para probar en IRB:
2 + 3
user_name = "Developer"
puts "Hello, #{user_name}!"
[1, 2, 3].each { |num| puts num * 2 }
```

## Conceptos Clave del Módulo

- **Algorithm** (algoritmo): Secuencia de pasos para resolver un problema
- **Variable** (variable): Contenedor para almacenar datos
- **Data Type** (tipo de dato): Clasificación de datos (String, Integer, Float, Boolean)
- **Operator** (operador): Símbolo que realiza operaciones (matemáticas, lógicas, comparación)
- **Control Structure** (estructura de control): Controla el flujo de ejecución del programa
- **Debugging** (depuración): Proceso de encontrar y corregir errores
- **Syntax** (sintaxis): Reglas del lenguaje de programación

## Ejercicios Prácticos

Ve al archivo `ejercicios.rb` para practicar los conceptos aprendidos.

## Proyecto del Módulo

Ve al archivo `proyecto_calculadora_inteligente.rb` para completar el proyecto de este módulo.