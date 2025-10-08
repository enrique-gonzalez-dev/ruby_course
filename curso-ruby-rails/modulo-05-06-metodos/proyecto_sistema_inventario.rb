# Proyecto: Sistema de Inventario
# Módulo 5-6: Funciones y Métodos

puts "📦 SISTEMA DE INVENTARIO - TIENDA ONLINE 📦"
puts "="*60

# ==========================================
# DATOS DEL INVENTARIO
# ==========================================

# Base de datos simulada de productos
inventory = [
  {id: 1, name: "Laptop Gaming", category: "technology", price: 1299.99, stock: 5, discount: 10},
  {id: 2, name: "Camiseta Ruby", category: "clothing", price: 25.99, stock: 20, discount: 0},
  {id: 3, name: "Smartphone Pro", category: "technology", price: 899.99, stock: 8, discount: 15},
  {id: 4, name: "Auriculares Bluetooth", category: "technology", price: 199.99, stock: 12, discount: 5},
  {id: 5, name: "Jeans Premium", category: "clothing", price: 79.99, stock: 15, discount: 20},
  {id: 6, name: "Tablet 10''", category: "technology", price: 399.99, stock: 6, discount: 8},
  {id: 7, name: "Zapatillas Running", category: "sports", price: 129.99, stock: 25, discount: 0}
]

# ==========================================
# MÉTODOS DE UTILIDAD GENERAL
# ==========================================

def formatear_precio(price)
  "€#{sprintf('%.2f', price)}"
end

def formatear_porcentaje(percentage)
  "#{percentage}%"
end

def calcular_precio_con_descuento(price, discount)
  price * (1 - discount / 100.0)
end

def is_valid_product?(product)
  product.is_a?(Hash) &&
  product.key?(:id) &&
  product.key?(:name) &&
  product.key?(:price) &&
  product.key?(:stock)
end

# ==========================================
# MÉTODOS DE BÚSQUEDA Y FILTRADO
# ==========================================

def search_by_id(inventory, id)
  inventory.find { |product| product[:id] == id }
end

def search_by_name(inventory, name)
  inventory.select do |product|
    product[:name].downcase.include?(name.downcase)
  end
end

def filter_by_category(inventory, category)
  inventory.select { |product| product[:category] == category }
end

def filter_by_price_range(inventory, price_min, price_max)
  inventory.select do |product|
    price = calcular_precio_con_descuento(product[:price], product[:discount])
    price >= price_min && price <= price_max
  end
end

def products_with_stock(inventory)
  inventory.select { |product| product[:stock] > 0 }
end

def products_without_stock(inventory)
  inventory.select { |product| product[:stock] == 0 }
end

def products_with_discount(inventory)
  inventory.select { |product| product[:discount] > 0 }
end

# ==========================================
# MÉTODOS DE ANÁLISIS Y ESTADÍSTICAS
# ==========================================

def calculate_total_inventory_value(inventory)
  inventory.reduce(0) do |total, product|
    final_price = calcular_precio_con_descuento(product[:price], product[:discount])
    total + (final_price * product[:stock])
  end
end

def most_expensive_product(inventory)
  inventory.max_by { |product| product[:price] }
end

def cheapest_product(inventory)
  inventory.min_by { |product| product[:price] }
end

def calculate_average_discount(inventory)
  products_with_discount_list = products_with_discount(inventory)
  return 0 if products_with_discount_list.empty?
  
  total_discounts = products_with_discount_list.sum { |p| p[:discount] }
  total_discounts.to_f / products_with_discount_list.length
end

def products_by_category(inventory)
  categories = {}
  inventory.each do |product|
    category = product[:category]
    categories[category] ||= []
    categories[category] << product
  end
  categories
end

def stock_statistics(inventory)
  stocks = inventory.map { |p| p[:stock] }
  {
    total: stocks.sum,
    average: stocks.sum.to_f / stocks.length,
    maximum: stocks.max,
    minimum: stocks.min
  }
end

# ==========================================
# MÉTODOS DE GESTIÓN DE INVENTARIO
# ==========================================

def add_product(inventory, **product_data)
  # Validar datos requeridos
  required_fields = [:name, :category, :price, :stock]
  missing_fields = required_fields - product_data.keys
  
  unless missing_fields.empty?
    return "Error: Faltan campos requeridos: #{missing_fields.join(', ')}"
  end
  
  # Generar nuevo ID
  new_id = inventory.map { |p| p[:id] }.max + 1
  
  # Crear producto con valores por defecto
  new_product = {
    id: new_id,
    discount: 0
  }.merge(product_data)
  
  inventory << new_product
  "Producto agregado: #{new_product[:name]} (ID: #{new_id})"
end

def update_stock(inventory, id, new_stock)
  product = buscar_por_id(inventory, id)
  return "Producto no encontrado" if product.nil?
  
  previous_stock = product[:stock]
  product[:stock] = new_stock
  
  "Stock actualizado para #{product[:name]}: #{previous_stock} → #{new_stock}"
end

def apply_discount(inventory, id, discount)
  product = buscar_por_id(inventory, id)
  return "Producto no encontrado" if product.nil?
  
  previous_discount = product[:discount]
  product[:discount] = discount
  
  "Descuento actualizado para #{product[:name]}: #{previous_discount}% → #{discount}%"
end

# ==========================================
# MÉTODOS DE REPORTES
# ==========================================

def generar_reporte_completo(inventory)
  puts "\n" + "="*60
  puts "REPORTE COMPLETO DEL INVENTARIO"
  puts "="*60
  
  puts "\n📊 ESTADÍSTICAS GENERALES:"
  puts "Total de productos: #{inventory.length}"
  puts "Valor total del inventario: #{formatear_precio(calcular_valor_total_inventario(inventory))}"
  
  stats_stock = estadisticas_stock(inventory)
  puts "Stock total: #{stats_stock[:total]} unidades"
  puts "Stock promedio: #{sprintf('%.1f', stats_stock[:promedio])} unidades"
  
  puts "\n💰 PRECIOS:"
  most_expensive = producto_mas_caro(inventory)
  cheapest = producto_mas_barato(inventory)
  puts "Producto más caro: #{most_expensive[:name]} (#{formatear_precio(most_expensive[:price])})"
  puts "Producto más barato: #{cheapest[:name]} (#{formatear_precio(cheapest[:price])})"
  
  puts "\n🏷️ DESCUENTOS:"
  products_with_discount = productos_con_descuento(inventory)
  puts "Productos con descuento: #{products_with_discount.length}"
  puts "Descuento promedio: #{formatear_porcentaje(sprintf('%.1f', calcular_descuento_promedio(inventory)))}"
  
  puts "\n📦 POR CATEGORÍAS:"
  productos_por_categoria(inventory).each do |category, products|
    category_value = products.reduce(0) do |total, p|
      final_price = calcular_precio_con_descuento(p[:price], p[:discount])
      total + (final_price * p[:stock])
    end
    puts "#{category.capitalize}: #{products.length} productos, valor: #{formatear_precio(category_value)}"
  end
end

def mostrar_productos(products, title = "Productos")
  puts "\n#{title}:"
  puts "-" * title.length
  
  if products.empty?
    puts "No hay productos que mostrar."
    return
  end
  
  products.each do |product|
    original_price = product[:price]
    final_price = calcular_precio_con_descuento(original_price, product[:discount])
    
    discount_info = product[:discount] > 0 ? 
      " (#{formatear_porcentaje(product[:discount])} desc.)" : ""
    
    stock_status = product[:stock] == 0 ? " ❌ SIN STOCK" : 
                   product[:stock] < 5 ? " ⚠️ STOCK BAJO" : ""
    
    puts "#{product[:id]}. #{product[:name]}"
    puts "   Categoría: #{product[:category]} | Stock: #{product[:stock]}"
    puts "   Precio: #{formatear_precio(final_price)}#{discount_info}#{stock_status}"
  end
end

# ==========================================
# MÉTODOS DE SIMULACIÓN DE VENTAS
# ==========================================

def simular_venta(inventory, product_id, quantity)
  product = buscar_por_id(inventory, product_id)
  return "Producto no encontrado" if product.nil?
  
  if product[:stock] < quantity
    return "Stock insuficiente. Disponible: #{product[:stock]}, solicitado: #{quantity}"
  end
  
  unit_price = calcular_precio_con_descuento(product[:price], product[:discount])
  sale_total = unit_price * quantity
  
  # Actualizar stock
  product[:stock] -= quantity
  
  {
    product: product[:name],
    quantity: quantity,
    unit_price: unit_price,
    total: sale_total,
    remaining_stock: product[:stock]
  }
end

def procesar_multiples_ventas(inventory, sales)
  results = []
  total_sales = 0
  
  sales.each do |sale|
    id, quantity = sale
    result = simular_venta(inventory, id, quantity)
    
    if result.is_a?(Hash)
      results << result
      total_sales += result[:total]
    else
      results << {error: result, id: id, quantity: quantity}
    end
  end
  
  {sales: results, total: total_sales}
end

# ==========================================
# EJECUCIÓN DEL SISTEMA
# ==========================================

puts "Iniciando sistema de inventario..."

# Mostrar inventario inicial
mostrar_productos(inventory, "INVENTARIO INICIAL")

# Generar reporte completo
generar_reporte_completo(inventory)

# ==========================================
# SIMULACIONES DE OPERACIONES
# ==========================================

puts "\n🛍️ SIMULACIÓN DE OPERACIONES"
puts "="*40

# Búsquedas
puts "\n🔍 BÚSQUEDAS:"
searched_product = buscar_por_id(inventory, 3)
puts "Producto con ID 3: #{searched_product[:name]}" if searched_product

laptop_products = buscar_por_nombre(inventory, "laptop")
mostrar_productos(laptop_products, "Productos que contienen 'laptop'")

tech_products = filtrar_por_categoria(inventory, "technology")
mostrar_productos(tech_products, "Productos de tecnología")

range_products = filtrar_por_rango_precio(inventory, 100, 500)
mostrar_productos(range_products, "Productos entre €100 y €500")

# Operaciones de gestión
puts "\n📝 OPERACIONES DE GESTIÓN:"
puts agregar_producto(inventory, 
                     name: "Monitor 4K", 
                     category: "technology", 
                     price: 299.99, 
                     stock: 10, 
                     discount: 12)

puts actualizar_stock(inventory, 1, 3)
puts aplicar_descuento(inventory, 2, 15)

# Simulación de ventas
puts "\n💳 SIMULACIÓN DE VENTAS:"
daily_sales = [
  [1, 2],    # 2 Laptops Gaming
  [3, 1],    # 1 Smartphone Pro
  [4, 3],    # 3 Auriculares
  [2, 5],    # 5 Camisetas Ruby
  [7, 2]     # 2 Zapatillas
]

sales_result = procesar_multiples_ventas(inventory, daily_sales)

puts "Resumen de ventas del día:"
sales_result[:sales].each do |sale|
  if sale[:error]
    puts "❌ Error: #{sale[:error]} (Producto ID: #{sale[:id]})"
  else
    puts "✅ #{sale[:quantity]}x #{sale[:product]} = #{formatear_precio(sale[:total])}"
    puts "   Stock restante: #{sale[:remaining_stock]}"
  end
end

puts "\n💰 TOTAL DE VENTAS DEL DÍA: #{formatear_precio(sales_result[:total])}"

# Inventario final
puts "\n📦 INVENTARIO DESPUÉS DE LAS VENTAS:"
mostrar_productos(inventory, "INVENTARIO ACTUALIZADO")

# Productos que necesitan restock
low_stock_products = inventory.select { |p| p[:stock] < 5 }
mostrar_productos(low_stock_products, "⚠️ PRODUCTOS QUE NECESITAN RESTOCK")

puts "\n🎓 ¡Proyecto del Módulo 5-6 completado!"
puts "Has practicado:"
puts "• Definición de métodos con diferentes tipos de parámetros"
puts "• Uso de blocks para filtrar y procesar datos"
puts "• Métodos predicate y de validación"
puts "• Organización de código en funciones reutilizables"
puts "• Manipulación avanzada de arrays y hashes"