# Hacer una calculadora de compras que te calcule un porcentaje de descuento
# Vas a recibir un monto de compra y si el monto es mayor a $1000 vamos a tener un descuento de 10%, si es menor de 5%
# Debemos de imprimir al final el costo de la prenda, el total a descontar y el monto a pagar


puts "CALCULADORA DE COMPRAS PARA CONOCER EL PORCENTAJE DE DESCUENTO DE UN PRODUCTO"

price = 1159
discount_greather = 10.0
discount_less = 5.0

if price >= 1000
    final_price = price - (price * (discount_greather / 100)) 
    puts "El descuento final de tu producto con valor de $#{price} es: $ #{final_price} ya que tiene un descuento de % #{discount_greather}"
elsif price < 1000
    final_price = price - (price * (discount_less / 100) )
    puts "El descuento final de tu producto con valor de $ #{price} es: $ #{final_price} ya que tiene un descuento de % #{discount_less}"
end