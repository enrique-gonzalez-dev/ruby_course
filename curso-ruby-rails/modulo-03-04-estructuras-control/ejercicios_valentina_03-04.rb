# ==========================================
# EJERCICIO 1: Condicionales Básicas
# ==========================================

puts "\n--- Ejercicio 1: Condicionales Básicas ---"

# TODO: Completa las condiciones
age = 16
has_license = true

# Verifica si puede conducir (mayor de 18 años y tiene licencia)
if age >= 18
    puts "Tienes #{age} puedes conducir pero debe tener una licencia"
elsif age >= 18 && has_license
    puts "Tienes #{age} y tu licencia es #{has_license} todo en orden puede conducir"
else
    puts "Lo siento no puede conducir tienes #{age}, eres menor de edad"
end

#EJERCICO: UNLESS

puts "\n --- Ejercicio 2: Unless"

wear_sweater = true

unless wear_sweater
    puts "No puedes salir"
else 
    puts "Puedes salir"
end

# ==========================================
# EJERCICIO 2: case/when
# ==========================================

puts "\n--- Ejercicio 2: case/when ---"

# TODO: Crea un sistema de calificaciones
calification_student = 58   

case calification_student
when 100
    puts "Calificacion excelente: #{calification_student}"
when 90..99
    puts "Calificacion muy buena: #{calification_student}"
when 80..89
    puts "Calificacion buena: #{calification_student}"
when 70..79
    puts "Calificacion regular: #{calification_student}"
when 60..69
    puts "Calificacion mala: #{calification_student}"
when 50..59 
    puts "Has reprobado: #{calification_student}"
end 
    
    
# ==========================================
# EJERCICIO 3: Bucle while
# ==========================================

puts "\n--- Ejercicio 3: Bucle while ---"

# TODO: Cuenta de 1 a 10, pero salta el número 7
counter = 1

while counter <= 10
  if counter == 7
    counter += 1
    next
  end
  puts "Contador = #{counter}"
  counter += 1
end
# ==========================================
# EJERCICIO 4: Iterador times
# ==========================================

puts "\n--- Ejercicio 4: Iterador times ---"

# TODO: Imprime una tabla de multiplicar

number = 7

 10. times do |i|
  multiplier = i + 1
  result = number * multiplier
  puts "TABLA DEL #{number}"
  puts "#{number} * #{multiplier} = #{result}"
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


#LISTA DE COMPRAS
buy_list = ["jabon", "pasta", "tomates", "cepillo", "papas"]
price_products = [2.2, 1.9, 6.9, 3.6, 7.90]
contents = ["200 gr", "600 gr", "1 kg", "2 piezas", "250 gr"]

puts "Lista de compras 2"

buy_list.each_with_index do |product1, index|
  price = price_products[index]
  content = contents[index]
puts "#{index + 1} #{product1} (#{content}): #{price}"
end

#TOTAL
total_fin = 0
price_products.each {|price| total_fin += price}
puts "Cuenta total. $#{total_fin}"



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

#OTRA OPCION

puts "NUMEROS IMPARES"
10.times do |i|
  next if i.even?
  puts i
end

puts "NUMEROS PARES"
10.times do |i|
  next if i.odd?
  puts i
end

# ==========================================
# EJERCICIO 8: Control de flujo con break y next
# ==========================================

puts "\n--- Ejercicio 8: Control de flujo ---"

# TODO: Procesa números del 1 al 20
puts "Procesando números del 1 al 20:"
puts "(Saltamos múltiplos de 3, paramos en 15)"

20.times do |i|
  break if i == 15
  next if i % 3 == 0
  puts i 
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

#EJERCICO

passwords = ["jmkln.12_", "ewodtd,rg", "tuhgjn.srj", "mjrnd_8796.fs"]

puts "Tu contraseña debe cumplir con dos campos: . y _"

passwords.each do |password|
  if password.include?(".") && password.include?("_")
    puts "Tu contraseña es #{password}  - contraseña válida"
  else
    puts "Tu contraseña es #{password}  - contraseña inválida"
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

#EJERCICIO SIMULADOR

user_option = ["1", "2", "5", "4", "3"]

user_option.each_with_index do |option, choise|

puts "-------- OPCION #{choise + 1} --------"
puts "BIENVENIDO AL BANCO"
puts "Menu:"
puts "1. Ver saldo"
puts "2. Retiro"
puts "3. Deposito"
puts "4. Pago"
puts "5. Salir"
puts "Opcion elegida #{option}"

case option
  when "1"
    puts "Cuenta con un saldo de $5,398"
  when "2"
    puts "Haciendo retiro..."
  when "3"
    puts "Haciendo deposito..."
  when "4"
    puts "Haciendo pago, por favor espere..."
  when "5"
    puts "OPERACION REALIZADA CON EXITO, VUELVA PRONTO"
    break 
  else
    puts "Opción no válida"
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