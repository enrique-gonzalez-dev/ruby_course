# Ejemplos Prácticos para IRB

# Copia y pega estos ejemplos en IRB para practicar

puts "=== EJEMPLOS PARA PRACTICAR EN IRB ==="

# ==========================================
# EJEMPLO 1: Primeros pasos
# ==========================================

puts "\n--- Ejemplo 1: Primeros pasos ---"
puts "Copia estas líneas una por una en IRB:"
puts ""
puts "# Operaciones básicas"
puts "2 + 3"
puts "10 - 4"
puts "5 * 6"
puts "20 / 4"
puts ""
puts "# Variables"
puts 'nombre = "Tu nombre"'
puts "edad = 25"
puts 'puts "Hola #{nombre}, tienes #{edad} años"'

# ==========================================
# EJEMPLO 2: Strings
# ==========================================

puts "\n--- Ejemplo 2: Trabajando con Strings ---"
puts "# Métodos de strings"
puts 'mensaje = "hola mundo ruby"'
puts "mensaje.upcase"
puts "mensaje.capitalize"
puts "mensaje.reverse"
puts "mensaje.length"
puts 'mensaje.include?("ruby")'
puts 'mensaje.gsub("mundo", "planeta")'

# ==========================================
# EJEMPLO 3: Arrays
# ==========================================

puts "\n--- Ejemplo 3: Arrays ---"
puts "# Crear y manipular arrays"
puts "frutas = ['manzana', 'banana', 'naranja']"
puts "frutas[0]"
puts "frutas << 'uva'"
puts "frutas.length"
puts "frutas.each { |fruta| puts fruta }"
puts "frutas.map { |fruta| fruta.upcase }"

# ==========================================
# EJEMPLO 4: Hashes
# ==========================================

puts "\n--- Ejemplo 4: Hashes ---"
puts "# Crear y usar hashes"
puts "persona = {nombre: 'Ana', edad: 30, ciudad: 'Madrid'}"
puts "persona[:nombre]"
puts "persona[:edad]"
puts "persona[:profesion] = 'Programadora'"
puts "persona.keys"
puts "persona.values"

# ==========================================
# EJEMPLO 5: Condicionales
# ==========================================

puts "\n--- Ejemplo 5: Condicionales ---"
puts "# Probar diferentes condiciones"
puts "edad = 20"
puts "if edad >= 18"
puts '  puts "Mayor de edad"'
puts "else"
puts '  puts "Menor de edad"'
puts "end"
puts ""
puts "# Operador ternario"
puts 'mensaje = edad >= 18 ? "Adulto" : "Joven"'

# ==========================================
# EJEMPLO 6: Bucles
# ==========================================

puts "\n--- Ejemplo 6: Bucles ---"
puts "# Diferentes tipos de bucles"
puts "5.times { |i| puts i }"
puts "(1..5).each { |i| puts i }"
puts "[1,2,3].each { |num| puts num * 2 }"
puts ""
puts "# Con condiciones"
puts "(1..10).each do |num|"
puts "  if num.even?"
puts '    puts "#{num} es par"'
puts "  end"
puts "end"

# ==========================================
# EJEMPLO 7: Métodos útiles
# ==========================================

puts "\n--- Ejemplo 7: Métodos útiles ---"
puts "# Métodos que debes conocer"
puts "rand(1..10)  # Número aleatorio"
puts "Time.now     # Fecha y hora actual"
puts "[1,2,3,4,5].sample  # Elemento aleatorio"
puts "'hello'.chars       # Convertir a array de caracteres"
puts "42.to_s            # Convertir número a string"
puts "'42'.to_i          # Convertir string a número"

# ==========================================
# EJEMPLO 8: Ejercicios interactivos
# ==========================================

puts "\n--- Ejemplo 8: Ejercicios para hacer ---"
puts "# Prueba estos ejercicios en IRB:"
puts ""
puts "1. Crear un array con los días de la semana"
puts "2. Calcular el área de un círculo (π * r²)"
puts "3. Crear un hash con información de un libro"
puts "4. Contar cuántas vocales hay en tu nombre"
puts "5. Generar 5 números aleatorios y encontrar el mayor"

# ==========================================
# SOLUCIONES A LOS EJERCICIOS
# ==========================================

puts "\n--- Soluciones (no mires hasta intentarlo) ---"
puts ""
puts "# Ejercicio 1:"
puts "dias = ['lunes', 'martes', 'miércoles', 'jueves', 'viernes', 'sábado', 'domingo']"
puts ""
puts "# Ejercicio 2:"
puts "radio = 5"
puts "pi = 3.14159"
puts "area = pi * radio ** 2"
puts ""
puts "# Ejercicio 3:"
puts "libro = {titulo: 'El Quijote', autor: 'Cervantes', año: 1605}"
puts ""
puts "# Ejercicio 4:"
puts "nombre = 'tu_nombre'"
puts "vocales = nombre.downcase.chars.count { |c| 'aeiou'.include?(c) }"
puts ""
puts "# Ejercicio 5:"
puts "numeros = Array.new(5) { rand(1..100) }"
puts "mayor = numeros.max"

puts "\n¡Diviértete practicando en IRB! 🎉"