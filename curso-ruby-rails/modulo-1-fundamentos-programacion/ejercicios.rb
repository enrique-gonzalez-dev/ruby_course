# Ejercicios Prácticos - Módulo 1: Fundamentos de Programación

puts "=== EXERCISES MODULE 1: PROGRAMMING FUNDAMENTALS ==="
puts "=== EJERCICIOS MÓDULO 1: FUNDAMENTOS DE PROGRAMACIÓN ==="

# ==========================================
# EXERCISE 1: Variables and Data Types
# EJERCICIO 1: Variables y Tipos de Datos
# ==========================================

puts "\n--- Exercise 1: Variables and Data Types ---"
puts "--- Ejercicio 1: Variables y Tipos de Datos ---"

# TODO: Declare the following variables (Declara las siguientes variables):
# - A variable called 'student_name' with your name (una variable llamada 'student_name' con tu nombre)
# - A variable called 'student_age' with your age (una variable llamada 'student_age' con tu edad)
# - A variable called 'is_student' with the value true (una variable llamada 'is_student' con el valor true)
# - A variable called 'home_city' with your city name (una variable llamada 'home_city' con el nombre de tu ciudad)

# Write your code here (Escribe tu código aquí):
student_name = "John Doe"      # Change this to your name (Cambia esto por tu nombre)
student_age = 25               # Change this to your age (Cambia esto por tu edad)
is_student = true
home_city = "Madrid"           # Change this to your city (Cambia esto por tu ciudad)

# Verification (Verificación):
puts "My name is: #{student_name}"              # Mi nombre es
puts "I am #{student_age} years old"            # Tengo #{student_age} años
puts "Am I a student? #{is_student}"            # ¿Soy estudiante?
puts "I live in: #{home_city}"                  # Vivo en

# Data types verification (Verificación de tipos de datos)
puts "\nData Types Check (Verificación de Tipos de Datos):"
puts "student_name is a #{student_name.class}"
puts "student_age is a #{student_age.class}"
puts "is_student is a #{is_student.class}"
puts "home_city is a #{home_city.class}"

# ==========================================
# EXERCISE 2: Arithmetic Operators
# EJERCICIO 2: Operadores Aritméticos
# ==========================================

puts "\n--- Exercise 2: Arithmetic Operators ---"
puts "--- Ejercicio 2: Operadores Aritméticos ---"

# TODO: Calculate the following using variables (Calcula lo siguiente usando variables):
# - The sum of 15 + 27 (La suma de 15 + 27)
# - The multiplication of 8 * 9 (La multiplicación de 8 * 9)
# - The division of 100 / 4 (La división de 100 / 4)
# - The remainder of 17 divided by 5 (El resto de 17 dividido entre 5)

# Write your code here (Escribe tu código aquí):
first_number = 15
second_number = 27
sum_result = first_number + second_number

multiplication_a = 8
multiplication_b = 9
multiplication_result = multiplication_a * multiplication_b

dividend = 100
divisor = 4
division_result = dividend / divisor

number_for_modulo = 17
modulo_divisor = 5
remainder_result = number_for_modulo % modulo_divisor

puts "#{first_number} + #{second_number} = #{sum_result}"
puts "#{multiplication_a} * #{multiplication_b} = #{multiplication_result}"
puts "#{dividend} / #{divisor} = #{division_result}"
puts "#{number_for_modulo} % #{modulo_divisor} = #{remainder_result} (remainder/resto)"

# ==========================================
# EXERCISE 3: Comparison Operators
# EJERCICIO 3: Operadores de Comparación
# ==========================================

puts "\n--- Exercise 3: Comparison Operators ---"
puts "--- Ejercicio 3: Operadores de Comparación ---"

# TODO: Evaluate the following comparisons (Evalúa las siguientes comparaciones):
# - Is 10 greater than 5? (¿Es 10 mayor que 5?)
# - Is 7 equal to 7? (¿Es 7 igual a 7?)
# - Is 3 different from 3? (¿Es 3 diferente de 3?)
# - Is 15 less than or equal to 20? (¿Es 15 menor o igual que 20?)

# Write your code here (Escribe tu código aquí):
comparison_a = 10
comparison_b = 5
is_greater = comparison_a > comparison_b

equal_a = 7
equal_b = 7
is_equal = equal_a == equal_b

different_a = 3
different_b = 3
is_different = different_a != different_b

less_equal_a = 15
less_equal_b = 20
is_less_or_equal = less_equal_a <= less_equal_b

puts "Is #{comparison_a} greater than #{comparison_b}? #{is_greater}"
puts "Is #{equal_a} equal to #{equal_b}? #{is_equal}"
puts "Is #{different_a} different from #{different_b}? #{is_different}"
puts "Is #{less_equal_a} less than or equal to #{less_equal_b}? #{is_less_or_equal}"

# ==========================================
# EXERCISE 4: String Interpolation
# EJERCICIO 4: Interpolación de Strings
# ==========================================

puts "\n--- Exercise 4: String Interpolation ---"
puts "--- Ejercicio 4: Interpolación de Strings ---"

# TODO: Create the following variables and use them in a message (Crea las siguientes variables y úsalas en un mensaje):
product_name = "Laptop"
product_price = 899.99
discount_percentage = 10

# Create a message that says (Crea un mensaje que diga): 
# "The product Laptop costs $899.99 with a 10% discount"
complete_message = "The product #{product_name} costs $#{product_price} with a #{discount_percentage}% discount"
puts complete_message

# Calculate final price (Calcular precio final)
discount_amount = product_price * (discount_percentage / 100.0)
final_price = product_price - discount_amount
final_message = "Final price after discount: $#{final_price}"
puts final_message

# ==========================================
# EXERCISE 5: Logical Operators
# EJERCICIO 5: Operadores Lógicos
# ==========================================

puts "\n--- Exercise 5: Logical Operators ---"
puts "--- Ejercicio 5: Operadores Lógicos ---"

# TODO: Evaluate the following logical expressions (Evalúa las siguientes expresiones lógicas):
is_adult = true
has_license = false

# Can drive? (needs to be adult AND have license) (¿Puede conducir? necesita ser mayor de edad Y tener licencia)
can_drive = is_adult && has_license

# Can enter movies? (can be adult OR accompanied) (¿Puede entrar al cine? puede ser mayor de edad O acompañado)
is_accompanied = true
can_enter_movies = is_adult || is_accompanied

# Is NOT a minor? (¿NO es menor de edad?)
is_not_minor = !is_adult

puts "Can drive? #{can_drive}"                    # ¿Puede conducir?
puts "Can enter movies? #{can_enter_movies}"      # ¿Puede entrar al cine?
puts "Is NOT a minor? #{is_not_minor}"            # ¿NO es menor de edad?

# ==========================================
# EXERCISE 6: Type Conversion
# EJERCICIO 6: Conversión de Tipos
# ==========================================

puts "\n--- Exercise 6: Type Conversion ---"
puts "--- Ejercicio 6: Conversión de Tipos ---"

# TODO: Convert the following values (Convierte los siguientes valores):
number_as_string = "42"
decimal_as_string = "3.14"
boolean_as_string = "true"

string_to_integer = number_as_string.to_i
string_to_float = decimal_as_string.to_f
integer_back_to_string = string_to_integer.to_s
float_to_integer = string_to_float.to_i

puts "String '#{number_as_string}' converted to integer: #{string_to_integer}"
puts "String '#{decimal_as_string}' converted to float: #{string_to_float}"
puts "Integer #{string_to_integer} back to string: '#{integer_back_to_string}'"
puts "Float #{string_to_float} converted to integer: #{float_to_integer}"

# ==========================================
# EXERCISE 7: Basic Control Structures
# EJERCICIO 7: Estructuras de Control Básicas
# ==========================================

puts "\n--- Exercise 7: Basic Control Structures ---"
puts "--- Ejercicio 7: Estructuras de Control Básicas ---"

# TODO: Create age validation (Crear validación de edad)
current_age = 20

if current_age >= 18
  age_status = "Adult"          # Adulto
elsif current_age >= 13
  age_status = "Teenager"       # Adolescente
else
  age_status = "Child"          # Niño
end

puts "With age #{current_age}, you are: #{age_status}"

# TODO: Grade evaluation (Evaluación de calificaciones)
student_grade = 85

grade_letter = if student_grade >= 90
                 "A - Excellent"    # Excelente
               elsif student_grade >= 80
                 "B - Very Good"    # Muy Bueno
               elsif student_grade >= 70
                 "C - Good"         # Bueno
               elsif student_grade >= 60
                 "D - Sufficient"   # Suficiente
               else
                 "F - Insufficient" # Insuficiente
               end

puts "With grade #{student_grade}, your letter grade is: #{grade_letter}"

# ==========================================
# EXERCISE 8: Simple Loops
# EJERCICIO 8: Bucles Simples
# ==========================================

puts "\n--- Exercise 8: Simple Loops ---"
puts "--- Ejercicio 8: Bucles Simples ---"

# TODO: Use times iterator to print numbers (Usa iterador times para imprimir números)
puts "Counting from 1 to 5 (Contando del 1 al 5):"
5.times do |counter|
  current_number = counter + 1
  puts "Number: #{current_number}"
end

# TODO: Use each with an array (Usar each con un array)
fruits = ["apple", "banana", "orange", "grape"]  # manzana, plátano, naranja, uva
puts "\nFruit list (Lista de frutas):"
fruits.each_with_index do |fruit, index|
  position = index + 1
  puts "#{position}. #{fruit.capitalize}"
end

# ==========================================
# EXERCISE 9: Problem Solving
# EJERCICIO 9: Resolución de Problemas
# ==========================================

puts "\n--- Exercise 9: Problem Solving ---"
puts "--- Ejercicio 9: Resolución de Problemas ---"

# TODO: Calculate the area and perimeter of a rectangle (Calcular área y perímetro de un rectángulo)
rectangle_length = 8
rectangle_width = 5

# Step 1: Calculate area (Paso 1: Calcular área)
rectangle_area = rectangle_length * rectangle_width

# Step 2: Calculate perimeter (Paso 2: Calcular perímetro)
rectangle_perimeter = 2 * (rectangle_length + rectangle_width)

puts "Rectangle with length #{rectangle_length} and width #{rectangle_width}:"
puts "Area: #{rectangle_area} square units"      # Área: unidades cuadradas
puts "Perimeter: #{rectangle_perimeter} units"   # Perímetro: unidades

# TODO: Calculate circle area (Calcular área de círculo)
circle_radius = 3
pi_value = 3.14159

circle_area = pi_value * (circle_radius ** 2)
puts "\nCircle with radius #{circle_radius}:"
puts "Area: #{circle_area.round(2)} square units"

# ==========================================
# EXERCISE 10: Temperature Converter
# EJERCICIO 10: Convertidor de Temperatura
# ==========================================

puts "\n--- Exercise 10: Temperature Converter ---"
puts "--- Ejercicio 10: Convertidor de Temperatura ---"

# TODO: Convert Celsius to Fahrenheit (Convertir Celsius a Fahrenheit)
# Formula: F = (C * 9/5) + 32
celsius_temperature = 25

fahrenheit_temperature = (celsius_temperature * 9.0/5.0) + 32

puts "#{celsius_temperature}°C = #{fahrenheit_temperature}°F"

# TODO: Convert Fahrenheit to Celsius (Convertir Fahrenheit a Celsius)
# Formula: C = (F - 32) * 5/9
fahrenheit_input = 77

celsius_result = (fahrenheit_input - 32) * 5.0/9.0

puts "#{fahrenheit_input}°F = #{celsius_result.round(2)}°C"

# ==========================================
# EXERCISE 11: Algorithm Practice
# EJERCICIO 11: Práctica de Algoritmos
# ==========================================

puts "\n--- Exercise 11: Algorithm Practice ---"
puts "--- Ejercicio 11: Práctica de Algoritmos ---"

# TODO: Find the largest of three numbers (Encontrar el mayor de tres números)
number_one = 15
number_two = 8
number_three = 22

largest_number = if number_one >= number_two && number_one >= number_three
                   number_one
                 elsif number_two >= number_three
                   number_two
                 else
                   number_three
                 end

puts "The largest of #{number_one}, #{number_two}, #{number_three} is: #{largest_number}"

# TODO: Calculate factorial (Calcular factorial)
factorial_number = 5
factorial_result = 1

puts "\nCalculating factorial of #{factorial_number}:"
factorial_number.times do |i|
  current_factor = i + 1
  factorial_result *= current_factor
  puts "Step #{current_factor}: #{factorial_result}"
end

puts "#{factorial_number}! = #{factorial_result}"

# ==========================================
# EXERCISE 12: Debugging Practice
# EJERCICIO 12: Práctica de Debugging
# ==========================================

puts "\n--- Exercise 12: Debugging Practice ---"
puts "--- Ejercicio 12: Práctica de Debugging ---"

# TODO: Practice debugging techniques (Practicar técnicas de debugging)
user_input = "123"
puts "Debug: user_input = #{user_input.inspect}"
puts "Debug: user_input class = #{user_input.class}"

# Convert and verify (Convertir y verificar)
numeric_value = user_input.to_i
puts "Debug: after conversion = #{numeric_value.inspect}"
puts "Debug: converted class = #{numeric_value.class}"

# Check if conversion was successful (Verificar si la conversión fue exitosa)
if numeric_value > 0 || user_input == "0"
  puts "Conversion successful: #{numeric_value}"
else
  puts "Conversion failed, original: #{user_input}"
end

puts "\n🎉 Congratulations! You have completed all Module 1 exercises"
puts "🎉 ¡Felicidades! Has completado todos los ejercicios del Módulo 1"

puts "\nKey concepts practiced (Conceptos clave practicados):"
puts "✅ Variables and data types (Variables y tipos de datos)"
puts "✅ Operators (Operadores)"
puts "✅ Control structures (Estructuras de control)"
puts "✅ Problem solving (Resolución de problemas)"
puts "✅ Debugging basics (Fundamentos de debugging)"