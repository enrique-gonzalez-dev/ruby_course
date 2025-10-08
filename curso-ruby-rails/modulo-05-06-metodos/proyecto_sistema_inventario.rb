# Proyecto: Sistema de Inventario
# Módulo 5-6: Funciones y Métodos

puts "📦 SISTEMA DE INVENTARIO - TIENDA ONLINE 📦"
puts "="*60

# ==========================================
# DATOS DEL INVENTARIO
# ==========================================

# Base de datos simulada de productos
inventario = [
  {id: 1, nombre: "Laptop Gaming", categoria: "tecnologia", precio: 1299.99, stock: 5, descuento: 10},
  {id: 2, nombre: "Camiseta Ruby", categoria: "ropa", precio: 25.99, stock: 20, descuento: 0},
  {id: 3, nombre: "Smartphone Pro", categoria: "tecnologia", precio: 899.99, stock: 8, descuento: 15},
  {id: 4, nombre: "Auriculares Bluetooth", categoria: "tecnologia", precio: 199.99, stock: 12, descuento: 5},
  {id: 5, nombre: "Jeans Premium", categoria: "ropa", precio: 79.99, stock: 15, descuento: 20},
  {id: 6, nombre: "Tablet 10''", categoria: "tecnologia", precio: 399.99, stock: 6, descuento: 8},
  {id: 7, nombre: "Zapatillas Running", categoria: "deportes", precio: 129.99, stock: 25, descuento: 0}
]

# ==========================================
# MÉTODOS DE UTILIDAD GENERAL
# ==========================================

def formatear_precio(precio)
  "€#{sprintf('%.2f', precio)}"
end

def formatear_porcentaje(porcentaje)
  "#{porcentaje}%"
end

def calcular_precio_con_descuento(precio, descuento)
  precio * (1 - descuento / 100.0)
end

def es_producto_valido?(producto)
  producto.is_a?(Hash) &&
  producto.key?(:id) &&
  producto.key?(:nombre) &&
  producto.key?(:precio) &&
  producto.key?(:stock)
end

# ==========================================
# MÉTODOS DE BÚSQUEDA Y FILTRADO
# ==========================================

def buscar_por_id(inventario, id)
  inventario.find { |producto| producto[:id] == id }
end

def buscar_por_nombre(inventario, nombre)
  inventario.select do |producto|
    producto[:nombre].downcase.include?(nombre.downcase)
  end
end

def filtrar_por_categoria(inventario, categoria)
  inventario.select { |producto| producto[:categoria] == categoria }
end

def filtrar_por_rango_precio(inventario, precio_min, precio_max)
  inventario.select do |producto|
    precio = calcular_precio_con_descuento(producto[:precio], producto[:descuento])
    precio >= precio_min && precio <= precio_max
  end
end

def productos_con_stock(inventario)
  inventario.select { |producto| producto[:stock] > 0 }
end

def productos_sin_stock(inventario)
  inventario.select { |producto| producto[:stock] == 0 }
end

def productos_con_descuento(inventario)
  inventario.select { |producto| producto[:descuento] > 0 }
end

# ==========================================
# MÉTODOS DE ANÁLISIS Y ESTADÍSTICAS
# ==========================================

def calcular_valor_total_inventario(inventario)
  inventario.reduce(0) do |total, producto|
    precio_final = calcular_precio_con_descuento(producto[:precio], producto[:descuento])
    total + (precio_final * producto[:stock])
  end
end

def producto_mas_caro(inventario)
  inventario.max_by { |producto| producto[:precio] }
end

def producto_mas_barato(inventario)
  inventario.min_by { |producto| producto[:precio] }
end

def calcular_descuento_promedio(inventario)
  productos_con_desc = productos_con_descuento(inventario)
  return 0 if productos_con_desc.empty?
  
  total_descuentos = productos_con_desc.sum { |p| p[:descuento] }
  total_descuentos.to_f / productos_con_desc.length
end

def productos_por_categoria(inventario)
  categorias = {}
  inventario.each do |producto|
    categoria = producto[:categoria]
    categorias[categoria] ||= []
    categorias[categoria] << producto
  end
  categorias
end

def estadisticas_stock(inventario)
  stocks = inventario.map { |p| p[:stock] }
  {
    total: stocks.sum,
    promedio: stocks.sum.to_f / stocks.length,
    maximo: stocks.max,
    minimo: stocks.min
  }
end

# ==========================================
# MÉTODOS DE GESTIÓN DE INVENTARIO
# ==========================================

def agregar_producto(inventario, **datos_producto)
  # Validar datos requeridos
  campos_requeridos = [:nombre, :categoria, :precio, :stock]
  campos_faltantes = campos_requeridos - datos_producto.keys
  
  unless campos_faltantes.empty?
    return "Error: Faltan campos requeridos: #{campos_faltantes.join(', ')}"
  end
  
  # Generar nuevo ID
  nuevo_id = inventario.map { |p| p[:id] }.max + 1
  
  # Crear producto con valores por defecto
  nuevo_producto = {
    id: nuevo_id,
    descuento: 0
  }.merge(datos_producto)
  
  inventario << nuevo_producto
  "Producto agregado: #{nuevo_producto[:nombre]} (ID: #{nuevo_id})"
end

def actualizar_stock(inventario, id, nuevo_stock)
  producto = buscar_por_id(inventario, id)
  return "Producto no encontrado" if producto.nil?
  
  stock_anterior = producto[:stock]
  producto[:stock] = nuevo_stock
  
  "Stock actualizado para #{producto[:nombre]}: #{stock_anterior} → #{nuevo_stock}"
end

def aplicar_descuento(inventario, id, descuento)
  producto = buscar_por_id(inventario, id)
  return "Producto no encontrado" if producto.nil?
  
  descuento_anterior = producto[:descuento]
  producto[:descuento] = descuento
  
  "Descuento actualizado para #{producto[:nombre]}: #{descuento_anterior}% → #{descuento}%"
end

# ==========================================
# MÉTODOS DE REPORTES
# ==========================================

def generar_reporte_completo(inventario)
  puts "\n" + "="*60
  puts "REPORTE COMPLETO DEL INVENTARIO"
  puts "="*60
  
  puts "\n📊 ESTADÍSTICAS GENERALES:"
  puts "Total de productos: #{inventario.length}"
  puts "Valor total del inventario: #{formatear_precio(calcular_valor_total_inventario(inventario))}"
  
  stats_stock = estadisticas_stock(inventario)
  puts "Stock total: #{stats_stock[:total]} unidades"
  puts "Stock promedio: #{sprintf('%.1f', stats_stock[:promedio])} unidades"
  
  puts "\n💰 PRECIOS:"
  mas_caro = producto_mas_caro(inventario)
  mas_barato = producto_mas_barato(inventario)
  puts "Producto más caro: #{mas_caro[:nombre]} (#{formatear_precio(mas_caro[:precio])})"
  puts "Producto más barato: #{mas_barato[:nombre]} (#{formatear_precio(mas_barato[:precio])})"
  
  puts "\n🏷️ DESCUENTOS:"
  productos_desc = productos_con_descuento(inventario)
  puts "Productos con descuento: #{productos_desc.length}"
  puts "Descuento promedio: #{formatear_porcentaje(sprintf('%.1f', calcular_descuento_promedio(inventario)))}"
  
  puts "\n📦 POR CATEGORÍAS:"
  productos_por_categoria(inventario).each do |categoria, productos|
    valor_categoria = productos.reduce(0) do |total, p|
      precio_final = calcular_precio_con_descuento(p[:precio], p[:descuento])
      total + (precio_final * p[:stock])
    end
    puts "#{categoria.capitalize}: #{productos.length} productos, valor: #{formatear_precio(valor_categoria)}"
  end
end

def mostrar_productos(productos, titulo = "Productos")
  puts "\n#{titulo}:"
  puts "-" * titulo.length
  
  if productos.empty?
    puts "No hay productos que mostrar."
    return
  end
  
  productos.each do |producto|
    precio_original = producto[:precio]
    precio_final = calcular_precio_con_descuento(precio_original, producto[:descuento])
    
    info_descuento = producto[:descuento] > 0 ? 
      " (#{formatear_porcentaje(producto[:descuento])} desc.)" : ""
    
    estado_stock = producto[:stock] == 0 ? " ❌ SIN STOCK" : 
                   producto[:stock] < 5 ? " ⚠️ STOCK BAJO" : ""
    
    puts "#{producto[:id]}. #{producto[:nombre]}"
    puts "   Categoría: #{producto[:categoria]} | Stock: #{producto[:stock]}"
    puts "   Precio: #{formatear_precio(precio_final)}#{info_descuento}#{estado_stock}"
  end
end

# ==========================================
# MÉTODOS DE SIMULACIÓN DE VENTAS
# ==========================================

def simular_venta(inventario, id_producto, cantidad)
  producto = buscar_por_id(inventario, id_producto)
  return "Producto no encontrado" if producto.nil?
  
  if producto[:stock] < cantidad
    return "Stock insuficiente. Disponible: #{producto[:stock]}, solicitado: #{cantidad}"
  end
  
  precio_unitario = calcular_precio_con_descuento(producto[:precio], producto[:descuento])
  total_venta = precio_unitario * cantidad
  
  # Actualizar stock
  producto[:stock] -= cantidad
  
  {
    producto: producto[:nombre],
    cantidad: cantidad,
    precio_unitario: precio_unitario,
    total: total_venta,
    stock_restante: producto[:stock]
  }
end

def procesar_multiples_ventas(inventario, ventas)
  resultados = []
  total_ventas = 0
  
  ventas.each do |venta|
    id, cantidad = venta
    resultado = simular_venta(inventario, id, cantidad)
    
    if resultado.is_a?(Hash)
      resultados << resultado
      total_ventas += resultado[:total]
    else
      resultados << {error: resultado, id: id, cantidad: cantidad}
    end
  end
  
  {ventas: resultados, total: total_ventas}
end

# ==========================================
# EJECUCIÓN DEL SISTEMA
# ==========================================

puts "Iniciando sistema de inventario..."

# Mostrar inventario inicial
mostrar_productos(inventario, "INVENTARIO INICIAL")

# Generar reporte completo
generar_reporte_completo(inventario)

# ==========================================
# SIMULACIONES DE OPERACIONES
# ==========================================

puts "\n🛍️ SIMULACIÓN DE OPERACIONES"
puts "="*40

# Búsquedas
puts "\n🔍 BÚSQUEDAS:"
producto_buscado = buscar_por_id(inventario, 3)
puts "Producto con ID 3: #{producto_buscado[:nombre]}" if producto_buscado

productos_laptop = buscar_por_nombre(inventario, "laptop")
mostrar_productos(productos_laptop, "Productos que contienen 'laptop'")

productos_tecnologia = filtrar_por_categoria(inventario, "tecnologia")
mostrar_productos(productos_tecnologia, "Productos de tecnología")

productos_rango = filtrar_por_rango_precio(inventario, 100, 500)
mostrar_productos(productos_rango, "Productos entre €100 y €500")

# Operaciones de gestión
puts "\n📝 OPERACIONES DE GESTIÓN:"
puts agregar_producto(inventario, 
                     nombre: "Monitor 4K", 
                     categoria: "tecnologia", 
                     precio: 299.99, 
                     stock: 10, 
                     descuento: 12)

puts actualizar_stock(inventario, 1, 3)
puts aplicar_descuento(inventario, 2, 15)

# Simulación de ventas
puts "\n💳 SIMULACIÓN DE VENTAS:"
ventas_del_dia = [
  [1, 2],    # 2 Laptops Gaming
  [3, 1],    # 1 Smartphone Pro
  [4, 3],    # 3 Auriculares
  [2, 5],    # 5 Camisetas Ruby
  [7, 2]     # 2 Zapatillas
]

resultado_ventas = procesar_multiples_ventas(inventario, ventas_del_dia)

puts "Resumen de ventas del día:"
resultado_ventas[:ventas].each do |venta|
  if venta[:error]
    puts "❌ Error: #{venta[:error]} (Producto ID: #{venta[:id]})"
  else
    puts "✅ #{venta[:cantidad]}x #{venta[:producto]} = #{formatear_precio(venta[:total])}"
    puts "   Stock restante: #{venta[:stock_restante]}"
  end
end

puts "\n💰 TOTAL DE VENTAS DEL DÍA: #{formatear_precio(resultado_ventas[:total])}"

# Inventario final
puts "\n📦 INVENTARIO DESPUÉS DE LAS VENTAS:"
mostrar_productos(inventario, "INVENTARIO ACTUALIZADO")

# Productos que necesitan restock
productos_bajo_stock = inventario.select { |p| p[:stock] < 5 }
mostrar_productos(productos_bajo_stock, "⚠️ PRODUCTOS QUE NECESITAN RESTOCK")

puts "\n🎓 ¡Proyecto del Módulo 5-6 completado!"
puts "Has practicado:"
puts "• Definición de métodos con diferentes tipos de parámetros"
puts "• Uso de blocks para filtrar y procesar datos"
puts "• Métodos predicate y de validación"
puts "• Organización de código en funciones reutilizables"
puts "• Manipulación avanzada de arrays y hashes"