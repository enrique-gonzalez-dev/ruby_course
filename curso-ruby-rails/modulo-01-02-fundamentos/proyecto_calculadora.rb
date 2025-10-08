# Proyecto: Calculadora Personal
# Módulo 1-2: Fundamentos de Programación

puts "=== CALCULADORA PERSONAL ==="
puts "¡Bienvenido a tu primera calculadora en Ruby!"

# ==========================================
# PARTE 1: INFORMACIÓN PERSONAL
# ==========================================

puts "\n--- PARTE 1: Tu Información ---"

# TODO: Personaliza esta información
user_name = "Tu Nombre"        # Cambia esto
user_age = 20                   # Cambia esto
user_city = "Tu Ciudad"        # Cambia esto

puts "Hola #{user_name}, tienes #{user_age} años y vives en #{user_city}"

# ==========================================
# PARTE 2: CALCULADORA BÁSICA
# ==========================================

puts "\n--- PARTE 2: Calculadora Básica ---"

# Números para calcular (puedes cambiarlos)
first_number = 25
second_number = 8

puts "Vamos a calcular con #{first_number} y #{second_number}:"

# Realiza todas las operaciones
sum = first_number + second_number
subtraction = first_number - second_number
multiplication = first_number * second_number
division = first_number.to_f / second_number  # .to_f para obtener decimales
modulo = first_number % second_number
power = first_number ** 2  # first_number al cuadrado

# Muestra los resultados
puts "#{first_number} + #{second_number} = #{sum}"
puts "#{first_number} - #{second_number} = #{subtraction}"
puts "#{first_number} * #{second_number} = #{multiplication}"
puts "#{first_number} / #{second_number} = #{division}"
puts "#{first_number} % #{second_number} = #{modulo} (resto)"
puts "#{first_number} al cuadrado = #{power}"

# ==========================================
# PARTE 3: CALCULADORA DE COMPRAS
# ==========================================

puts "\n--- PARTE 3: Calculadora de Compras ---"

# Información de productos
product1_name = "Camiseta"
product1_price = 19.99
product1_quantity = 2

product2_name = "Pantalones"
product2_price = 45.50
product2_quantity = 1

product3_name = "Zapatos"
product3_price = 89.99
product3_quantity = 1

# Cálculos por producto
subtotal1 = product1_price * product1_quantity
subtotal2 = product2_price * product2_quantity
subtotal3 = product3_price * product3_quantity

# Total de la compra
total_without_taxes = subtotal1 + subtotal2 + subtotal3
taxes = total_without_taxes * 0.21  # 21% de IVA
total_with_taxes = total_without_taxes + taxes

# Mostrar recibo de compra
puts "\n=== RECIBO DE COMPRA ==="
puts "Cliente: #{user_name}"
puts "Ciudad: #{user_city}"
puts "------------------------"
puts "#{product1_quantity}x #{product1_name} @ €#{product1_price} = €#{subtotal1}"
puts "#{product2_quantity}x #{product2_name} @ €#{product2_price} = €#{subtotal2}"
puts "#{product3_quantity}x #{product3_name} @ €#{product3_price} = €#{subtotal3}"
puts "------------------------"
puts "Subtotal: €#{total_without_taxes}"
puts "IVA (21%): €#{taxes.round(2)}"
puts "TOTAL: €#{total_with_taxes.round(2)}"

# ==========================================
# PARTE 4: ANÁLISIS DE DATOS
# ==========================================

puts "\n--- PARTE 4: Análisis de Compra ---"

# Producto más caro
most_expensive_product = if product1_price > product2_price && product1_price > product3_price
                          product1_name
                        elsif product2_price > product3_price
                          product2_name
                        else
                          product3_name
                        end

# Cantidad total de productos
total_products = product1_quantity + product2_quantity + product3_quantity

# Precio promedio por producto
average_price = total_without_taxes / total_products

puts "Producto más caro: #{most_expensive_product}"
puts "Total de productos comprados: #{total_products}"
puts "Precio promedio por producto: €#{average_price.round(2)}"

# Verificaciones lógicas
large_purchase = total_with_taxes > 100
discount_applicable = total_products >= 3

puts "¿Es una compra grande? (>€100): #{large_purchase}"
puts "¿Descuento aplicable? (≥3 productos): #{discount_applicable}"

# ==========================================
# PARTE 5: ESTADÍSTICAS PERSONALES
# ==========================================

puts "\n--- PARTE 5: Estadísticas Personales ---"

# Calcular años hasta ciertos hitos
years_until_30 = 30 - user_age
years_until_65 = 65 - user_age

# Solo mostrar si tiene sentido
if years_until_30 > 0
  puts "Te faltan #{years_until_30} años para cumplir 30"
elsif years_until_30 == 0
  puts "¡Tienes exactamente 30 años!"
else
  puts "Ya has cumplido 30 años hace #{years_until_30.abs} años"
end

if years_until_65 > 0
  puts "Te faltan #{years_until_65} años para jubilarte (65 años)"
else
  puts "¡Ya tienes edad de jubilación!"
end

# ==========================================
# PARTE 6: MENSAJE FINAL
# ==========================================

puts "\n=== PROYECTO COMPLETADO ==="
puts "¡Felicidades #{user_name}!"
puts "Has completado tu primera calculadora en Ruby."
puts "Has trabajado con:"
puts "- Variables y tipos de datos"
puts "- Operadores aritméticos y lógicos"
puts "- Interpolación de strings"
puts "- Conversión de tipos"
puts "- Cálculos matemáticos básicos"

puts "\n¡Estás listo para el siguiente módulo!"

# ==========================================
# EJERCICIOS ADICIONALES (OPCIONAL)
# ==========================================

puts "\n--- EJERCICIOS ADICIONALES ---"
puts "1. Cambia los precios de los productos y recalcula"
puts "2. Añade un cuarto producto a la compra"
puts "3. Calcula un descuento del 10% si la compra es mayor a €150"
puts "4. Crea tu propia calculadora de propinas para restaurantes"