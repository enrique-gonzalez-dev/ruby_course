# Proyecto: Smart Calculator (Calculadora Inteligente)
# Módulo 1: Fundamentos de Programación

puts "🧮 SMART CALCULATOR - CALCULADORA INTELIGENTE 🧮"
puts "="*60

# ==========================================
# PROJECT OVERVIEW (RESUMEN DEL PROYECTO)
# ==========================================

puts "Welcome to your first Ruby project!"
puts "¡Bienvenido a tu primer proyecto en Ruby!"
puts ""
puts "This calculator will help you practice:"
puts "Esta calculadora te ayudará a practicar:"
puts "✅ Variables and data types (Variables y tipos de datos)"
puts "✅ Operators (Operadores)"
puts "✅ Control structures (Estructuras de control)"
puts "✅ Problem solving (Resolución de problemas)"

# ==========================================
# PART 1: USER INFORMATION
# PARTE 1: INFORMACIÓN DEL USUARIO
# ==========================================

puts "\n" + "="*40
puts "PART 1: USER SETUP (CONFIGURACIÓN DE USUARIO)"
puts "="*40

# TODO: Customize this information (Personaliza esta información)
user_name = "Your Name"           # Change this (Cambia esto)
user_age = 20                     # Change this (Cambia esto)  
user_city = "Your City"           # Change this (Cambia esto)
is_programmer = false             # Are you already a programmer? (¿Ya eres programador?)

puts "Hello #{user_name}! You are #{user_age} years old and live in #{user_city}"
puts "¡Hola #{user_name}! Tienes #{user_age} años y vives en #{user_city}"

programming_status = if is_programmer
                       "You are already a programmer! 👨‍💻"  # Ya eres programador
                     else
                       "You are learning to program! 🎓"     # Estás aprendiendo a programar
                     end
puts programming_status

# ==========================================
# PART 2: BASIC CALCULATOR
# PARTE 2: CALCULADORA BÁSICA
# ==========================================

puts "\n" + "="*40
puts "PART 2: BASIC CALCULATIONS (CÁLCULOS BÁSICOS)"
puts "="*40

# Numbers for calculations (Números para calcular)
first_number = 25
second_number = 8

puts "Working with numbers: #{first_number} and #{second_number}"
puts "Trabajando con los números: #{first_number} y #{second_number}"

# Perform all basic operations (Realizar todas las operaciones básicas)
addition_result = first_number + second_number
subtraction_result = first_number - second_number
multiplication_result = first_number * second_number
division_result = first_number.to_f / second_number  # Convert to float for decimals
modulo_result = first_number % second_number
power_result = first_number ** 2  # first_number squared

# Display results (Mostrar resultados)
puts "\nBasic Operations (Operaciones Básicas):"
puts "#{first_number} + #{second_number} = #{addition_result}"
puts "#{first_number} - #{second_number} = #{subtraction_result}"
puts "#{first_number} * #{second_number} = #{multiplication_result}"
puts "#{first_number} / #{second_number} = #{division_result.round(2)}"
puts "#{first_number} % #{second_number} = #{modulo_result} (remainder/resto)"
puts "#{first_number}² = #{power_result}"

# ==========================================
# PART 3: SHOPPING CALCULATOR
# PARTE 3: CALCULADORA DE COMPRAS
# ==========================================

puts "\n" + "="*40
puts "PART 3: SHOPPING CALCULATOR (CALCULADORA DE COMPRAS)"
puts "="*40

# Product information (Información de productos)
product_1_name = "Ruby T-Shirt"
product_1_price = 19.99
product_1_quantity = 2

product_2_name = "Programming Book"
product_2_price = 45.50
product_2_quantity = 1

product_3_name = "Wireless Mouse"
product_3_price = 29.99
product_3_quantity = 1

# Calculate subtotals (Calcular subtotales)
subtotal_1 = product_1_price * product_1_quantity
subtotal_2 = product_2_price * product_2_quantity
subtotal_3 = product_3_price * product_3_quantity

# Calculate totals (Calcular totales)
subtotal_before_tax = subtotal_1 + subtotal_2 + subtotal_3
tax_rate = 0.21  # 21% VAT (IVA del 21%)
tax_amount = subtotal_before_tax * tax_rate
total_with_tax = subtotal_before_tax + tax_amount

# Display shopping receipt (Mostrar recibo de compra)
puts "\n=== SHOPPING RECEIPT / RECIBO DE COMPRA ==="
puts "Customer: #{user_name}"
puts "City: #{user_city}"
puts "Date: #{Time.now.strftime('%Y-%m-%d')}"
puts "-" * 50
puts "#{product_1_quantity}x #{product_1_name} @ $#{product_1_price} = $#{subtotal_1}"
puts "#{product_2_quantity}x #{product_2_name} @ $#{product_2_price} = $#{subtotal_2}"
puts "#{product_3_quantity}x #{product_3_name} @ $#{product_3_price} = $#{subtotal_3}"
puts "-" * 50
puts "Subtotal: $#{subtotal_before_tax}"
puts "Tax (#{(tax_rate * 100).to_i}%): $#{tax_amount.round(2)}"
puts "TOTAL: $#{total_with_tax.round(2)}"

# ==========================================
# PART 4: FINANCIAL ANALYSIS
# PARTE 4: ANÁLISIS FINANCIERO
# ==========================================

puts "\n" + "="*40
puts "PART 4: FINANCIAL ANALYSIS (ANÁLISIS FINANCIERO)"
puts "="*40

# Budget analysis (Análisis de presupuesto)
monthly_salary = 2500.00
monthly_expenses = 1800.00
savings_goal = 500.00

# Calculate financial metrics (Calcular métricas financieras)
monthly_savings = monthly_salary - monthly_expenses
savings_percentage = (monthly_savings / monthly_salary) * 100
can_reach_goal = monthly_savings >= savings_goal
goal_difference = monthly_savings - savings_goal

puts "Financial Analysis for #{user_name}:"
puts "Análisis Financiero para #{user_name}:"
puts ""
puts "Monthly Salary: $#{monthly_salary}"      # Salario mensual
puts "Monthly Expenses: $#{monthly_expenses}"  # Gastos mensuales
puts "Monthly Savings: $#{monthly_savings}"    # Ahorros mensuales
puts "Savings Percentage: #{savings_percentage.round(1)}%"  # Porcentaje de ahorro
puts ""

# Goal evaluation (Evaluación de objetivos)
if can_reach_goal
  puts "✅ Congratulations! You can reach your savings goal!"
  puts "✅ ¡Felicidades! Puedes alcanzar tu objetivo de ahorro!"
  if goal_difference > 0
    puts "You will save $#{goal_difference} extra!"
    puts "¡Ahorrarás $#{goal_difference} extra!"
  end
else
  deficit = goal_difference.abs
  puts "❌ You need $#{deficit} more to reach your goal"
  puts "❌ Necesitas $#{deficit} más para alcanzar tu objetivo"
end

# ==========================================
# PART 5: GRADE CALCULATOR
# PARTE 5: CALCULADORA DE CALIFICACIONES
# ==========================================

puts "\n" + "="*40
puts "PART 5: GRADE CALCULATOR (CALCULADORA DE CALIFICACIONES)"
puts "="*40

# Test scores (Calificaciones de exámenes)
test_1_score = 85
test_2_score = 92
test_3_score = 78
test_4_score = 88

# Calculate average (Calcular promedio)
total_tests = 4
total_score = test_1_score + test_2_score + test_3_score + test_4_score
average_score = total_score.to_f / total_tests

# Determine letter grade (Determinar calificación con letra)
letter_grade = if average_score >= 90
                 "A - Excellent"    # Excelente
               elsif average_score >= 80
                 "B - Very Good"    # Muy Bueno
               elsif average_score >= 70
                 "C - Good"         # Bueno
               elsif average_score >= 60
                 "D - Sufficient"   # Suficiente
               else
                 "F - Insufficient" # Insuficiente
               end

# Performance analysis (Análisis de rendimiento)
is_passing = average_score >= 60
improvement_needed = 90 - average_score

puts "Grade Report for #{user_name}:"
puts "Reporte de Calificaciones para #{user_name}:"
puts ""
puts "Test 1: #{test_1_score}/100"
puts "Test 2: #{test_2_score}/100"
puts "Test 3: #{test_3_score}/100"
puts "Test 4: #{test_4_score}/100"
puts "-" * 30
puts "Average: #{average_score.round(1)}/100"       # Promedio
puts "Letter Grade: #{letter_grade}"                # Calificación con letra
puts "Passing: #{is_passing ? 'Yes' : 'No'}"       # Aprobado

if improvement_needed > 0
  puts "Points needed for A: #{improvement_needed.round(1)}"
  puts "Puntos necesarios para A: #{improvement_needed.round(1)}"
end

# ==========================================
# PART 6: TEMPERATURE CONVERTER
# PARTE 6: CONVERTIDOR DE TEMPERATURA
# ==========================================

puts "\n" + "="*40
puts "PART 6: TEMPERATURE CONVERTER (CONVERTIDOR DE TEMPERATURA)"
puts "="*40

# Temperature data for the week (Datos de temperatura de la semana)
temperatures_celsius = [22, 25, 28, 30, 26, 24, 21]
days_of_week = ["Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday", "Sunday"]

puts "Weekly Temperature Report (Reporte Semanal de Temperatura):"
puts "City: #{user_city}"
puts ""

# Convert each temperature and analyze (Convertir cada temperatura y analizar)
total_celsius = 0
temperatures_celsius.each_with_index do |temp_c, index|
  day = days_of_week[index]
  temp_f = (temp_c * 9.0/5.0) + 32
  
  # Determine weather status (Determinar estado del clima)
  weather_status = if temp_c <= 15
                     "Cold ❄️"      # Frío
                   elsif temp_c <= 25
                     "Mild 🌤️"      # Templado
                   elsif temp_c <= 35
                     "Hot ☀️"       # Caluroso
                   else
                     "Very Hot 🔥"  # Muy caluroso
                   end
  
  puts "#{day}: #{temp_c}°C (#{temp_f.round(1)}°F) - #{weather_status}"
  total_celsius += temp_c
end

# Calculate weekly statistics (Calcular estadísticas semanales)
average_celsius = total_celsius.to_f / temperatures_celsius.length
average_fahrenheit = (average_celsius * 9.0/5.0) + 32
max_temp = temperatures_celsius.max
min_temp = temperatures_celsius.min

puts ""
puts "Weekly Statistics (Estadísticas Semanales):"
puts "Average: #{average_celsius.round(1)}°C (#{average_fahrenheit.round(1)}°F)"
puts "Maximum: #{max_temp}°C"
puts "Minimum: #{min_temp}°C"

# ==========================================
# PART 7: ALGORITHM CHALLENGE
# PARTE 7: DESAFÍO DE ALGORITMO
# ==========================================

puts "\n" + "="*40
puts "PART 7: ALGORITHM CHALLENGE (DESAFÍO DE ALGORITMO)"
puts "="*40

# Number analysis (Análisis de números)
test_numbers = [15, 8, 23, 42, 7, 91, 34, 56]

puts "Analyzing numbers: #{test_numbers.join(', ')}"
puts "Analizando números: #{test_numbers.join(', ')}"
puts ""

# Find various statistics (Encontrar varias estadísticas)
largest_number = test_numbers.max
smallest_number = test_numbers.min
sum_of_numbers = test_numbers.sum
count_of_numbers = test_numbers.length
average_of_numbers = sum_of_numbers.to_f / count_of_numbers

# Count even and odd numbers (Contar números pares e impares)
even_count = 0
odd_count = 0

test_numbers.each do |number|
  if number % 2 == 0
    even_count += 1
  else
    odd_count += 1
  end
end

# Display analysis (Mostrar análisis)
puts "Statistical Analysis (Análisis Estadístico):"
puts "Largest number: #{largest_number}"      # Número mayor
puts "Smallest number: #{smallest_number}"    # Número menor
puts "Sum: #{sum_of_numbers}"                 # Suma
puts "Count: #{count_of_numbers}"             # Cantidad
puts "Average: #{average_of_numbers.round(2)}" # Promedio
puts "Even numbers: #{even_count}"            # Números pares
puts "Odd numbers: #{odd_count}"              # Números impares

# ==========================================
# PART 8: PROJECT SUMMARY
# PARTE 8: RESUMEN DEL PROYECTO
# ==========================================

puts "\n" + "="*60
puts "PROJECT COMPLETED! (¡PROYECTO COMPLETADO!)"
puts "="*60

puts "🎉 Congratulations #{user_name}!"
puts "🎉 ¡Felicidades #{user_name}!"
puts ""
puts "You have successfully completed your first Ruby project!"
puts "¡Has completado exitosamente tu primer proyecto en Ruby!"
puts ""

puts "Skills practiced (Habilidades practicadas):"
puts "✅ Variable declaration and assignment (Declaración y asignación de variables)"
puts "✅ Data type usage (Uso de tipos de datos)"
puts "✅ Arithmetic operations (Operaciones aritméticas)"
puts "✅ Comparison operations (Operaciones de comparación)"
puts "✅ Logical operations (Operaciones lógicas)"
puts "✅ Conditional statements (Declaraciones condicionales)"
puts "✅ Loop structures (Estructuras de bucle)"
puts "✅ Problem-solving algorithms (Algoritmos de resolución de problemas)"
puts "✅ Code organization (Organización de código)"
puts "✅ Debugging techniques (Técnicas de debugging)"

puts ""
puts "Next steps (Próximos pasos):"
puts "📚 Continue to Module 2: Object-Oriented Programming"
puts "📚 Continúa al Módulo 2: Programación Orientada a Objetos"
puts "🎯 Practice more with IRB (Ruby Interactive Console)"
puts "🎯 Practica más con IRB (Consola Interactiva de Ruby)"

puts ""
puts "🚀 You're ready for the next challenge!"
puts "🚀 ¡Estás listo para el siguiente desafío!"