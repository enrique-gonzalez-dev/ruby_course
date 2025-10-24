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
my_name = "Romina"
my_age = 16
is_student = true
city = "Pachuca"

puts "Mi nombre es #{my_name} tengo #{my_age} años, ¿soy etudiante? #{is_student} y vivo en #{city}"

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
sum_result_1 = 15 + 27
mult_result_1 = 8 * 9
div_result_1 = 100.0 / 4.0
modul_result_1 = 17 % 5

puts "El resultado de la suma 15 + 27 es: #{sum_result_1}"
puts "El resultado de la multiplicacion 8 * 9 es: #{mult_result_1}"
puts "El resultado de la division 100 / 9 es: #{div_result_1}"
puts "El resultado del modulo 17 % 5 es: #{modul_result_1}"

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
greather_than = 10 > 5
equal_than = 7 == 7
different_than = 3 != 3
less_or_equal_than = 15 <= 20

puts "¿10 es mayor que 5? #{greather_than}"
puts "¿7 es igual a 7? #{equal_than}"
puts "¿3 es diferente de 3? #{different_than}"
puts "¿15 es menor o igual a 20? #{less_or_equal_than}"


# ==========================================
# EJERCICIO 4: Interpolación de Strings
# ==========================================

puts "\n--- Ejercicio 4: Interpolación de Strings ---"

# TODO: Crea las siguientes variables y úsalas en un mensaje:
product = "Laptop"
price = 899.99
discount = 10

# Crea un mensaje que diga: "El producto Laptop cuesta $899.99 con un descuento del 10%"
puts "El producto #{product} cuesta $ #{price} con un descuento del #{discount}%"