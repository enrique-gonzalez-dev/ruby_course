# Ejercicios Prácticos - Módulo 3-4: Estructuras de Control

puts "=== EJERCICIOS MÓDULO 3-4: ESTRUCTURAS DE CONTROL ==="

# ==========================================
# EJERCICIO 1: Condicionales Básicas
# ==========================================

puts "\n--- Ejercicio 1: Condicionales Básicas ---"

# TODO: Completa las condiciones
age = 16
has_license = true

# Verifica si puede conducir (mayor de 18 años y tiene licencia)
if age >= 18 && has_license
  puts "Puede conducir"
elsif age >= 18
  puts "Puede conducir pero necesita licencia"
elsif has_license
  puts "Tiene licencia pero es menor de edad"
else
  puts "No puede conducir"
end

# ==========================================
# EJERCICIO 2: case/when
# ==========================================

puts "\n--- Ejercicio 2: case/when ---"

# TODO: Crea un sistema de calificaciones
grade = 85

rating = case grade
               when 90..100
                 "A - Excelente"
               when 80..89
                 "B - Muy Bueno"
               when 70..79
                 "C - Bueno"
               when 60..69
                 "D - Suficiente"
               else
                 "F - Insuficiente"
               end

puts "Con una nota de #{grade}, tu calificación es: #{rating}"

# ==========================================
# EJERCICIO 3: Bucle while
# ==========================================

puts "\n--- Ejercicio 3: Bucle while ---"

# TODO: Cuenta de 1 a 10, pero salta el número 7
counter = 1

puts "Contando del 1 al 10 (saltando el 7):"
while counter <= 10
  if counter != 7
    puts counter
  end
  counter += 1
end

# ==========================================
# EJERCICIO 4: Iterador times
# ==========================================

puts "\n--- Ejercicio 4: Iterador times ---"

# TODO: Imprime una tabla de multiplicar
number = 5
puts "Tabla de multiplicar del #{number}:"

10.times do |i|
  multiplier = i + 1
  result = number * multiplier
  puts "#{number} x #{multiplier} = #{result}"
end

# ==========================================
# EJERCICIO 5: Array y each
# ==========================================

puts "\n--- Ejercicio 5: Array y each ---"

# TODO: Procesa una lista de compras
shopping_list = ["pan", "leche", "huevos", "queso", "frutas"]
prices = [1.50, 0.90, 2.20, 4.50, 3.80]

puts "Lista de compras:"
shopping_list.each_with_index do |product, index|
  price = prices[index]
  puts "#{index + 1}. #{product.capitalize}: €#{price}"
end

# Calcular total
total = 0
prices.each { |price| total += price }
puts "Total de la compra: €#{total}"

# ==========================================
# EJERCICIO 6: Filtrado con condiciones
# ==========================================

puts "\n--- Ejercicio 6: Filtrado con condiciones ---"

# TODO: Filtra números pares e impares
numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

puts "Números pares:"
numbers.each do |number|
  puts number if number.even?
end

puts "Números impares:"
numbers.each do |number|
  puts number if number.odd?
end

# ==========================================
# EJERCICIO 7: Bucle anidado
# ==========================================

puts "\n--- Ejercicio 7: Bucle anidado ---"

# TODO: Crea una tabla de multiplicar del 1 al 5
puts "Tablas de multiplicar del 1 al 5:"

(1..5).each do |table|
  puts "\nTabla del #{table}:"
  (1..10).each do |multiplier|
    result = table * multiplier
    puts "  #{table} x #{multiplier} = #{result}"
  end
end

# ==========================================
# EJERCICIO 8: Control de flujo con break y next
# ==========================================

puts "\n--- Ejercicio 8: Control de flujo ---"

# TODO: Procesa números del 1 al 20
puts "Procesando números del 1 al 20:"
puts "(Saltamos múltiplos de 3, paramos en 15)"

(1..20).each do |number|
  break if number > 15
  next if number % 3 == 0
  puts "Procesando: #{number}"
end

# ==========================================
# EJERCICIO 9: Validación de entrada
# ==========================================

puts "\n--- Ejercicio 9: Validación de entrada ---"

# TODO: Valida diferentes tipos de datos
emails = ["usuario@email.com", "correo_invalido", "otro@dominio.org", "sin_arroba.com"]

puts "Validando emails:"
emails.each do |email|
  if email.include?("@") && email.include?(".")
    puts "✓ #{email} - Válido"
  else
    puts "✗ #{email} - Inválido"
  end
end

# ==========================================
# EJERCICIO 10: Menú interactivo simulado
# ==========================================

puts "\n--- Ejercicio 10: Menú interactivo simulado ---"

# TODO: Simula respuestas de usuario
user_responses = ["1", "3", "2", "4"]

user_responses.each_with_index do |option, turn|
  puts "\n--- Turno #{turn + 1} ---"
  puts "Menú:"
  puts "1. Ver perfil"
  puts "2. Configuración"
  puts "3. Ayuda"
  puts "4. Salir"
  puts "Usuario eligió: #{option}"
  
  case option
  when "1"
    puts "→ Mostrando perfil del usuario"
  when "2"
    puts "→ Abriendo configuración"
  when "3"
    puts "→ Mostrando ayuda"
  when "4"
    puts "→ Saliendo del programa"
    break
  else
    puts "→ Opción no válida"
  end
end

# ==========================================
# EJERCICIO 11: Patrones con asteriscos
# ==========================================

puts "\n--- Ejercicio 11: Patrones con asteriscos ---"

# TODO: Crea diferentes patrones
puts "Patrón 1 - Triángulo:"
5.times do |i|
  puts "*" * (i + 1)
end

puts "\nPatrón 2 - Triángulo invertido:"
5.downto(1) do |i|
  puts "*" * i
end

puts "\nPatrón 3 - Pirámide:"
5.times do |i|
  spaces = " " * (5 - i - 1)
  asterisks = "*" * (2 * i + 1)
  puts spaces + asterisks
end

# ==========================================
# EJERCICIO 12: Análisis de datos
# ==========================================

puts "\n--- Ejercicio 12: Análisis de datos ---"

# TODO: Analiza las temperaturas de la semana
temperatures = [22, 25, 28, 30, 26, 24, 21]
days = ["Lunes", "Martes", "Miércoles", "Jueves", "Viernes", "Sábado", "Domingo"]

puts "Temperaturas de la semana:"
temperatures.each_with_index do |temp, index|
  day = days[index]
  status = case temp
           when 0..15
             "Frío"
           when 16..25
             "Templado"
           when 26..35
             "Caluroso"
           else
             "Extremo"
           end
  puts "#{day}: #{temp}°C (#{status})"
end

# Calcular estadísticas
total_temp = temperatures.sum
average = total_temp.to_f / temperatures.length
max_temp = temperatures.max
min_temp = temperatures.min

puts "\nEstadísticas:"
puts "Temperatura promedio: #{average.round(1)}°C"
puts "Temperatura máxima: #{max_temp}°C"
puts "Temperatura mínima: #{min_temp}°C"

# Días calurosos
hot_days = 0
temperatures.each { |temp| hot_days += 1 if temp > 25 }
puts "Días calurosos (>25°C): #{hot_days}"

puts "\n¡Felicidades! Has completado todos los ejercicios del Módulo 3-4"