# Ejercicios Prácticos - Módulo 1-2: Fundamentos

# Instrucciones:
# - Ejecuta estos ejercicios en la consola de Ruby (IRB)
# - También puedes ejecutar este archivo completo con: ruby ejercicios.rb
# - Intenta resolver cada ejercicio antes de ver la respuesta

puts "=== EJERCICIOS MÓDULO 1-2: FUNDAMENTOS ==="

# ==========================================
# EJERCICIO 1: Variables y Tipos de Datos
# ==========================================

puts "\n--- Ejercicio 1: Variables y Tipos de Datos ---"

# TODO: Declara las siguientes variables:
# - Una variable llamada 'my_name' con tu nombre
# - Una variable llamada 'my_age' con tu edad
# - Una variable llamada 'is_student' con el valor true
# - Una variable llamada 'city' con el nombre de tu ciudad

# Escribe tu código aquí:
my_name = "Romina"       # Cambia esto por tu nombre
my_age = 16               # Cambia esto por tu edad
is_student = true
city = "Pachuca"           # Cambia esto por tu ciudad

# Verificación:
puts "Mi nombre es: #{my_name}"
puts "Tengo #{my_age} años"
puts "Soy estudiante: #{is_student}"
puts "Vivo en: #{city}"

# ==========================================
# EJERCICIO 2: Operadores Aritméticos
# ==========================================

puts "\n--- Ejercicio 2: Operadores Aritméticos ---"

# TODO: Calcula lo siguiente usando variables:
# - La suma de 15 + 27
# - La multiplicación de 8 * 9
# - La división de 100 / 4
# - El resto de 17 dividido entre 5

# Escribe tu código aquí:
sum_result = 15 + 27
multiplication_result = 8 * 9
division_result = 100 / 4
remainder_result = 17 % 5 

puts "15 + 27 = #{sum_result}"
puts "8 * 9 = #{multiplication_result}"
puts "100 / 4 = #{division_result}"
puts "17 % 5 = #{remainder_result}"

# ==========================================
# EJERCICIO 3: Operadores de Comparación
# ==========================================

puts "\n--- Ejercicio 3: Operadores de Comparación ---"

# TODO: Evalúa las siguientes comparaciones:
# - ¿Es 10 mayor que 5?
# - ¿Es 7 igual a 7?
# - ¿Es 3 diferente de 3?
# - ¿Es 15 menor o igual que 20?

# Escribe tu código aquí:
is_greater = 10 > 5
is_equal = 7 == 7
is_different = 3 != 3
is_less_equal = 15 <= 20

puts "¿Es 10 mayor que 5? #{is_greater}"
puts "¿Es 7 igual a 7? #{is_equal}"
puts "¿Es 3 diferente de 3? #{is_different}"
puts "¿Es 15 menor o igual que 20? #{is_less_equal}"

# ==========================================
# EJERCICIO 4: Interpolación de Strings
# ==========================================

puts "\n--- Ejercicio 4: Interpolación de Strings ---"

# TODO: Crea las siguientes variables y úsalas en un mensaje:
product = "Laptop"
price = 899.99
discount = 10

# Crea un mensaje que diga: "El producto Laptop cuesta $899.99 con un descuento del 10%"
complete_message = "El producto #{product} cuesta $#{price} con un descuento del #{discount}%"
puts complete_message

# ==========================================
# EJERCICIO 5: Operadores Lógicos
# ==========================================

puts "\n--- Ejercicio 5: Operadores Lógicos ---"

# TODO: Evalúa las siguientes expresiones lógicas:
is_adult = true
has_license = false

# ¿Puede conducir? (necesita ser mayor de edad Y tener licencia)
can_drive = is_adult && has_license

# ¿Puede entrar al cine? (puede ser mayor de edad O acompañado)
is_accompanied = true
can_enter_movies = is_adult || is_accompanied

puts "¿Puede conducir? #{can_drive}"
puts "¿Puede entrar al cine? #{can_enter_movies}"

# ==========================================
# EJERCICIO 6: Conversión de Tipos
# ==========================================

puts "\n--- Ejercicio 6: Conversión de Tipos ---"

# TODO: Convierte los siguientes valores:
number_as_string = "42"
decimal_as_string = "3.14"
string_to_number = number_as_string.to_i
string_to_decimal = decimal_as_string.to_f
number_to_string_again = string_to_number.to_s

puts "String '42' convertido a entero: #{string_to_number}"
puts "String '3.14' convertido a decimal: #{string_to_decimal}"
puts "Número 42 convertido de vuelta a string: '#{number_to_string_again}'"

# ==========================================
# EJERCICIO 7: Desafío - Calculadora Básica
# ==========================================

puts "\n--- Ejercicio 7: Desafío - Calculadora Básica ---"

# TODO: Crea una calculadora que:
# 1. Defina dos números
# 2. Realice las 4 operaciones básicas (+, -, *, /)
# 3. Muestre los resultados

number_1 = 20
number_2 = 4

sum = number_1 + number_2
subtraction = number_1 - number_2
multiplication = number_1 * number_2
division = number_1 / number_2

puts "Calculadora para #{number_1} y #{number_2}:"
puts "#{number_1} + #{number_2} = #{sum}"
puts "#{number_1} - #{number_2} = #{subtraction}"
puts "#{number_1} * #{number_2} = #{multiplication}"
puts "#{number_1} / #{number_2} = #{division}"

puts "\n¡Felicidades! Has completado todos los ejercicios del Módulo 1-2"