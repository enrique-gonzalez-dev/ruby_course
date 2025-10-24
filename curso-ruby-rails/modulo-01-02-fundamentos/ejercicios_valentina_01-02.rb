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

puts "Mi nombre es #{my_name} tengo #{my_age} años, #{is_student ? "soy estudiante" : "no soy estudiante"} y vivo en #{city}"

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
sum_1 = 15
sum_2 = 27
mult_1 = 8
mult_2 = 9
div_1 = 100.0
div_2 = 4.0
modul_1 = 17
modul_2 = 5

puts "El resultado de la suma #{sum_1} + #{sum_2} es: #{sum_1 + sum_2}"
puts "El resultado de la multiplicacion #{mult_1} * #{mult_2} es: #{mult_1 * mult_2}"
puts "El resultado de la division #{div_1} / #{div_2} es: #{div_1 / div_2}"
puts "El resultado del modulo #{modul_1} % #{modul_2} es: #{modul_1 % modul_2}"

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
greather_1 = 10
greather_2 = 5
equal_1 = 7
equal_2 = 7
different_1 = 3
different_2 = 3
less_or_equal_1 = 15
less_or_equal_2 = 20

puts "¿#{greather_1} es mayor que #{greather_2}? #{greather_1 > greather_2}"
puts "¿#{equal_1} es igual a #{equal_2} #{equal_1 == equal_2}"
puts "¿#{different_1} es diferente de #{different_2}? #{different_1 != different_2}"
puts "¿#{less_or_equal_1} es menor o igual a #{less_or_equal_2}? #{less_or_equal_1 <= less_or_equal_2}"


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