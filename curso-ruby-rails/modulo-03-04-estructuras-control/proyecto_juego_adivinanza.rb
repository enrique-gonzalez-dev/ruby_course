# Proyecto: Juego de Adivinanza de Números
# Módulo 3-4: Estructuras de Control

puts "🎮 ¡BIENVENIDO AL JUEGO DE ADIVINANZA! 🎮"
puts "="*50

# ==========================================
# CONFIGURACIÓN DEL JUEGO
# ==========================================

# Simularemos la entrada del usuario con un array de intentos
# En un juego real, usarías gets.chomp para obtener entrada del usuario
user_attempts = [50, 75, 62, 58, 60, 59]  # Simulando entrada del usuario
secret_number = 59
max_attempts = 6
initial_points = 100

puts "🎯 He pensado en un número entre 1 y 100"
puts "🎲 Tienes #{max_attempts} intentos para adivinarlo"
puts "🏆 Empiezas con #{initial_points} puntos"
puts "💰 Pierdes 10 puntos por cada intento fallido"
puts "\n¡Empecemos!"

# ==========================================
# VARIABLES DEL JUEGO
# ==========================================

attempts_made = 0
game_finished = false
current_points = initial_points
attempts_history = []

# ==========================================
# BUCLE PRINCIPAL DEL JUEGO
# ==========================================

while attempts_made < max_attempts && !game_finished
  attempts_made += 1
  
  # Simular entrada del usuario
  if attempts_made <= user_attempts.length
    attempt = user_attempts[attempts_made - 1]
  else
    # Si nos quedamos sin intentos simulados, generar uno aleatorio
    attempt = rand(1..100)
  end
  
  puts "\n--- Intento #{attempts_made} ---"
  puts "Tu número: #{attempt}"
  
  # Agregar al historial
  attempts_history << attempt
  
  # Verificar el intento
  if attempt == secret_number
    puts "🎉 ¡FELICIDADES! ¡Has adivinado el número!"
    puts "🏆 Número correcto: #{secret_number}"
    puts "✨ Lo lograste en #{attempts_made} intentos"
    game_finished = true
  elsif attempt < secret_number
    difference = secret_number - attempt
    current_points -= 10
    
    puts "📈 El número es MÁS ALTO"
    
    # Dar pistas adicionales
    case difference
    when 1..5
      puts "🔥 ¡Muy cerca! Estás ardiendo"
    when 6..10
      puts "🌡️ Caliente, muy cerca"
    when 11..20
      puts "🌞 Templado, te acercas"
    else
      puts "🧊 Frío, todavía lejos"
    end
    
  else # attempt > secret_number
    difference = attempt - secret_number
    current_points -= 10
    
    puts "📉 El número es MÁS BAJO"
    
    # Dar pistas adicionales
    case difference
    when 1..5
      puts "🔥 ¡Muy cerca! Estás ardiendo"
    when 6..10
      puts "🌡️ Caliente, muy cerca"
    when 11..20
      puts "🌞 Templado, te acercas"
    else
      puts "🧊 Frío, todavía lejos"
    end
  end
  
  # Mostrar estado actual
  unless game_finished
    puts "💰 Puntos actuales: #{current_points}"
    puts "🎲 Intentos restantes: #{max_attempts - attempts_made}"
    
    # Mostrar historial de intentos
    puts "📊 Tus intentos: #{attempts_history.join(', ')}"
  end
end

# ==========================================
# FINAL DEL JUEGO
# ==========================================

puts "\n" + "="*50
puts "🎮 JUEGO TERMINADO"
puts "="*50

if game_finished
  # Victoria
  puts "🏆 ¡GANASTE!"
  puts "🎯 Número secreto: #{secret_number}"
  puts "✨ Intentos utilizados: #{attempts_made}/#{max_attempts}"
  puts "💰 Puntos finales: #{current_points}"
  
  # Evaluar rendimiento
  case attempts_made
  when 1
    puts "🌟 ¡INCREÍBLE! Lo adivinaste al primer intento"
    classification = "Maestro Adivinador"
  when 2..3
    puts "🌟 ¡EXCELENTE! Muy pocos intentos"
    classification = "Experto"
  when 4..5
    puts "👍 ¡BUENO! Buen rendimiento"
    classification = "Competente"
  else
    puts "✅ ¡BIEN! Lo lograste justo a tiempo"
    classification = "Principiante"
  end
  
  puts "🏅 Clasificación: #{classification}"
  
else
  # Derrota
  puts "😞 ¡SE ACABARON LOS INTENTOS!"
  puts "🎯 El número secreto era: #{secret_number}"
  puts "💔 Puntos finales: #{current_points}"
  puts "🔄 ¡Inténtalo de nuevo!"
end

# ==========================================
# ESTADÍSTICAS DETALLADAS
# ==========================================

puts "\n📊 ESTADÍSTICAS DETALLADAS:"
puts "-" * 30

# Análisis de intentos
puts "Historial completo de intentos:"
attempts_history.each_with_index do |attempt, index|
  attempt_number = index + 1
  if attempt == secret_number
    puts "  #{attempt_number}. #{attempt} ✅ ¡CORRECTO!"
  elsif attempt < secret_number
    difference = secret_number - attempt
    puts "  #{attempt_number}. #{attempt} ⬆️ (muy bajo por #{difference})"
  else
    difference = attempt - secret_number
    puts "  #{attempt_number}. #{attempt} ⬇️ (muy alto por #{difference})"
  end
end

# Estadísticas numéricas
low_attempts = attempts_history.count { |i| i < secret_number }
high_attempts = attempts_history.count { |i| i > secret_number }

puts "\nAnálisis:"
puts "• Intentos demasiado bajos: #{low_attempts}"
puts "• Intentos demasiado altos: #{high_attempts}"

# Intento más cercano
differences = attempts_history.map { |i| (i - secret_number).abs }
min_difference = differences.min
closest_attempt = attempts_history[differences.index(min_difference)]

unless game_finished
  puts "• Intento más cercano: #{closest_attempt} (diferencia: #{min_difference})"
end

# Rango de intentos
if attempts_history.length > 1
  attempts_range = attempts_history.max - attempts_history.min
  puts "• Rango de números probados: #{attempts_history.min} - #{attempts_history.max} (#{attempts_range} números)"
end

# # ==========================================
# # BONUS: SIMULADOR DE ESTRATEGIAS
# # ==========================================

# puts "\n🤖 BONUS: SIMULADOR DE ESTRATEGIAS"
# puts "-" * 40

# # Simular estrategia de búsqueda binaria
# puts "¿Cómo funcionaría la búsqueda binaria?"

# binary_min = 1x
# binary_max = 100
# binary_attempts = 0

# while binary_min <= binary_max
#   binary_attempts += 1
#   middle = (binary_min + binary_max) / 2
  
#   puts "Intento #{binary_attempts}: Probar #{middle}"
  
#   if middle == secret_number
#     puts "  ✅ ¡Encontrado!"
#     break
#   elsif middle < secret_number
#     puts "  ⬆️ Muy bajo, buscar en #{middle + 1}-#{binary_max}"
#     binary_min = middle + 1
#   else
#     puts "  ⬇️ Muy alto, buscar en #{binary_min}-#{middle - 1}"
#     binary_max = middle - 1
#   end
# end

# puts "\n🧠 La búsqueda binaria lo habría encontrado en #{binary_attempts} intentos"

# # Comparar estrategias
# if game_finished
#   if attempts_made <= binary_attempts
#     puts "🏆 ¡Tu estrategia fue igual o mejor que la búsqueda binaria!"
#   else
#     difference = attempts_made - binary_attempts
#     puts "🤔 La búsqueda binaria habría sido #{difference} intentos más eficiente"
#   end
# end

# ==========================================
# EJERCICIOS ADICIONALES
# ==========================================

puts "\n📚 EJERCICIOS ADICIONALES:"
puts "1. Modificar el rango de números (ej: 1-50)"
puts "2. Cambiar el sistema de puntuación"
puts "3. Añadir diferentes niveles de dificultad"
puts "4. Implementar un sistema de pistas más sofisticado"
puts "5. Crear un modo multijugador"

puts "\n🎓 ¡Has completado el proyecto del Módulo 3-4!"
puts "Has practicado:"
puts "• Bucles while"
puts "• Condicionales complejas"
puts "• Arrays y manipulación de datos"
puts "• Control de flujo con break"
puts "• Iteradores each y each_with_index"