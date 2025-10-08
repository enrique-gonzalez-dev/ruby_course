# Ejercicios Prácticos - Módulo 5-6: Funciones y Métodos

puts "=== EJERCICIOS MÓDULO 5-6: FUNCIONES Y MÉTODOS ==="

# ==========================================
# EJERCICIO 1: Métodos Básicos
# ==========================================

puts "\n--- Ejercicio 1: Métodos Básicos ---"

# TODO: Define un método que calcule el área de un rectángulo
def rectangle_area(length, width)
  length * width
end

# TODO: Define un método que calcule el perímetro de un rectángulo
def rectangle_perimeter(length, width)
  2 * (length + width)
end

# Pruebas
length = 5
width = 3
puts "Rectángulo de #{length}x#{width}:"
puts "Área: #{rectangle_area(length, width)}"
puts "Perímetro: #{rectangle_perimeter(length, width)}"

# ==========================================
# EJERCICIO 2: Métodos con Valores por Defecto
# ==========================================

puts "\n--- Ejercicio 2: Métodos con Valores por Defecto ---"

# TODO: Crea un método de saludo personalizable
def custom_greeting(name, greeting = "Hola", language = "español")
  case language.downcase
  when "español"
    "#{greeting}, #{name}!"
  when "inglés", "english"
    "#{greeting}, #{name}!"
  when "francés", "french"
    "#{greeting}, #{name}!"
  else
    "#{greeting}, #{name}!"
  end
end

# Pruebas
puts custom_greeting("Ana")
puts custom_greeting("Luis", "Buenos días")
puts custom_greeting("Marie", "Bonjour", "francés")

# ==========================================
# EJERCICIO 3: Métodos Predicate
# ==========================================

puts "\n--- Ejercicio 3: Métodos Predicate ---"

# TODO: Define métodos que devuelvan true/false
def adult_age?(age)
  age >= 18
end

def even_number?(number)
  number % 2 == 0
end

def secure_password?(password)
  password.length >= 8 && 
  password.match?(/[A-Z]/) && 
  password.match?(/[0-9]/)
end

def valid_email?(email)
  email.include?("@") && email.include?(".")
end

# Pruebas
puts "¿Es mayor de edad (17)? #{adult_age?(17)}"
puts "¿Es mayor de edad (25)? #{adult_age?(25)}"
puts "¿Es par el 8? #{even_number?(8)}"
puts "¿Es par el 7? #{even_number?(7)}"
puts "¿Password123 es segura? #{secure_password?("Password123")}"
puts "¿1234 es segura? #{secure_password?("1234")}"
puts "¿Es válido usuario@email.com? #{valid_email?("usuario@email.com")}"

# ==========================================
# EJERCICIO 4: Métodos con Argumentos Variables
# ==========================================

puts "\n--- Ejercicio 4: Métodos con Argumentos Variables ---"

# TODO: Método que sume cualquier cantidad de números
def sum_all(*numbers)
  numbers.sum
end

# TODO: Método que encuentre el mayor de varios números
def find_maximum(*numbers)
  numbers.max
end

# TODO: Método que calcule el promedio
def calculate_average(*numbers)
  return 0 if numbers.empty?
  numbers.sum.to_f / numbers.length
end

# Pruebas
puts "Suma de 1,2,3,4,5: #{sum_all(1, 2, 3, 4, 5)}"
puts "Mayor de 10,5,8,3,15: #{find_maximum(10, 5, 8, 3, 15)}"
puts "Promedio de 2,4,6,8: #{calculate_average(2, 4, 6, 8)}"

# ==========================================
# EJERCICIO 5: Métodos con Argumentos con Nombre
# ==========================================

puts "\n--- Ejercicio 5: Métodos con Argumentos con Nombre ---"

# TODO: Método para crear perfil de usuario
def create_profile(name:, age:, city: "No especificada", profession: "No especificada")
  {
    name: name,
    age: age,
    city: city,
    profession: profession,
    created_at: Time.now.strftime("%Y-%m-%d")
  }
end

# Pruebas
profile1 = create_profile(name: "Ana", age: 28)
profile2 = create_profile(name: "Luis", age: 35, city: "Madrid", profession: "Ingeniero")

puts "Perfil 1: #{profile1}"
puts "Perfil 2: #{profile2}"

# ==========================================
# EJERCICIO 6: Trabajando con Blocks
# ==========================================

puts "\n--- Ejercicio 6: Trabajando con Blocks ---"

# TODO: Método que ejecute un block n veces
def repeat(times)
  times.times do |i|
    yield(i + 1) if block_given?
  end
end

# TODO: Método que filtre un array según un criterio
def filter_array(array)
  result = []
  array.each do |element|
    result << element if yield(element)
  end
  result
end

# Pruebas
puts "Repetir 3 veces:"
repeat(3) { |n| puts "Ejecución número #{n}" }

numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
even_numbers = filter_array(numbers) { |n| n.even? }
greater_than_5 = filter_array(numbers) { |n| n > 5 }

puts "Números pares: #{even_numbers}"
puts "Mayores que 5: #{greater_than_5}"

# ==========================================
# EJERCICIO 7: Procs y Lambdas
# ==========================================

puts "\n--- Ejercicio 7: Procs y Lambdas ---"

# TODO: Crear procs para operaciones matemáticas
square = Proc.new { |x| x ** 2 }
cube = Proc.new { |x| x ** 3 }
double = Proc.new { |x| x * 2 }

# TODO: Crear lambdas para validaciones
is_positive = ->(x) { x > 0 }
is_string = ->(x) { x.is_a?(String) }
valid_length = ->(text, min = 3) { text.length >= min }

# Pruebas
numbers = [1, 2, 3, 4, 5]
puts "Números originales: #{numbers}"
puts "Cuadrados: #{numbers.map(&square)}"
puts "Cubos: #{numbers.map(&cube)}"
puts "Dobles: #{numbers.map(&double)}"

puts "¿Es positivo 5? #{is_positive.call(5)}"
puts "¿Es positivo -3? #{is_positive.call(-3)}"
puts "¿Es string 'hola'? #{is_string.call('hola')}"
puts "¿Es string 42? #{is_string.call(42)}"
puts "¿Longitud válida 'Ruby'? #{valid_length.call('Ruby')}"

# ==========================================
# EJERCICIO 8: Métodos de Enumerable
# ==========================================

puts "\n--- Ejercicio 8: Métodos de Enumerable ---"

# Array de ejemplo
products = [
  {name: "Laptop", price: 999.99, category: "technology"},
  {name: "Camiseta", price: 19.99, category: "clothing"},
  {name: "Smartphone", price: 599.99, category: "technology"},
  {name: "Pantalones", price: 49.99, category: "clothing"},
  {name: "Auriculares", price: 149.99, category: "technology"}
]

# TODO: Filtrar productos por categoría
tech_products = products.select { |p| p[:category] == "technology" }

# TODO: Obtener solo los nombres
product_names = products.map { |p| p[:name] }

# TODO: Calcular precio total
total_price = products.reduce(0) { |total, p| total + p[:price] }

# TODO: Encontrar el producto más caro
most_expensive_product = products.max_by { |p| p[:price] }

# TODO: Verificar si hay productos baratos (menos de 50€)
has_cheap_products = products.any? { |p| p[:price] < 50 }

puts "Productos de tecnología:"
tech_products.each { |p| puts "  #{p[:name]} - €#{p[:price]}" }

puts "\nNombres de productos: #{product_names.join(', ')}"
puts "Precio total: €#{total_price}"
puts "Producto más caro: #{most_expensive_product[:name]} (€#{most_expensive_product[:price]})"
puts "¿Hay productos baratos? #{has_cheap_products}"

# ==========================================
# EJERCICIO 9: Calculadora Avanzada
# ==========================================

puts "\n--- Ejercicio 9: Calculadora Avanzada ---"

# TODO: Define métodos para una calculadora completa
def calculate(operation, a, b = nil)
  case operation
  when :addition, :add, "+"
    a + b
  when :subtraction, :subtract, "-"
    a - b
  when :multiplication, :multiply, "*"
    a * b
  when :division, :divide, "/"
    return "Error: División por cero" if b == 0
    a.to_f / b
  when :power, "**"
    a ** b
  when :square_root
    Math.sqrt(a)
  when :factorial
    return "Error: Factorial de número negativo" if a < 0
    (1..a).reduce(1, :*)
  else
    "Operación no reconocida"
  end
end

# Pruebas de la calculadora
puts "Suma 10 + 5: #{calculate(:addition, 10, 5)}"
puts "Resta 10 - 3: #{calculate(:subtraction, 10, 3)}"
puts "Multiplicación 4 * 6: #{calculate(:multiplication, 4, 6)}"
puts "División 15 / 3: #{calculate(:division, 15, 3)}"
puts "Potencia 2^8: #{calculate(:power, 2, 8)}"
puts "Raíz cuadrada de 16: #{calculate(:square_root, 16)}"
puts "Factorial de 5: #{calculate(:factorial, 5)}"

# ==========================================
# EJERCICIO 10: Sistema de Validaciones
# ==========================================

puts "\n--- Ejercicio 10: Sistema de Validaciones ---"

# TODO: Crea un sistema de validaciones reutilizable
def validate_data(data, **validations)
  errors = []
  
  validations.each do |field, rules|
    value = data[field]
    
    rules.each do |rule, parameter|
      case rule
      when :required
        errors << "#{field} es requerido" if value.nil? || value.to_s.strip.empty?
      when :min_length
        errors << "#{field} debe tener al menos #{parameter} caracteres" if value.to_s.length < parameter
      when :max_length
        errors << "#{field} debe tener máximo #{parameter} caracteres" if value.to_s.length > parameter
      when :type
        errors << "#{field} debe ser #{parameter}" unless value.is_a?(parameter)
      when :range
        errors << "#{field} debe estar entre #{parameter.first} y #{parameter.last}" unless parameter.cover?(value)
      end
    end
  end
  
  errors
end

# Pruebas del sistema de validaciones
user1 = {
  name: "Ana",
  age: 25,
  email: "ana@email.com",
  password: "password123"
}

user2 = {
  name: "",
  age: 15,
  email: "email_invalido",
  password: "123"
}

user_validations = {
  name: {requerido: true, longitud_minima: 2, longitud_maxima: 50},
  age: {requerido: true, tipo: Integer, rango: 18..100},
  email: {requerido: true, longitud_minima: 5},
  password: {requerido: true, longitud_minima: 8}
}

errors1 = validate_data(user1, user_validations)
errors2 = validate_data(user2, user_validations)

puts "Validación usuario 1:"
if errors1.empty?
  puts "  ✅ Usuario válido"
else
  puts "  ❌ Errores encontrados:"
  errors1.each { |error| puts "    - #{error}" }
end

puts "\nValidación usuario 2:"
if errors2.empty?
  puts "  ✅ Usuario válido"
else
  puts "  ❌ Errores encontrados:"
  errors2.each { |error| puts "    - #{error}" }
end

puts "\n¡Felicidades! Has completado todos los ejercicios del Módulo 5-6"