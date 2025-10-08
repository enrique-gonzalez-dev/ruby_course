# Módulo 9-10: Programación Orientada a Objetos (Avanzada)

## Duración: Semanas 9 y 10

### Objetivos del Módulo

- Dominar herencia y polimorfismo
- Entender y usar módulos y mixins
- Aplicar patrones de diseño básicos
- Crear jerarquías de clases eficientes

## Contenido Teórico

### 1. Herencia

La herencia permite crear nuevas clases basadas en clases existentes:

```ruby
class Vehiculo
  attr_accessor :marca, :modelo, :año
  
  def initialize(marca, modelo, año)
    @marca = marca
    @modelo = modelo
    @año = año
  end
  
  def arrancar
    "El #{@marca} #{@modelo} está arrancando..."
  end
  
  def detener
    "El vehículo se ha detenido."
  end
end

class Coche < Vehiculo
  attr_accessor :numero_puertas
  
  def initialize(marca, modelo, año, numero_puertas)
    super(marca, modelo, año)  # Llamar al constructor padre
    @numero_puertas = numero_puertas
  end
  
  def arrancar
    "#{super} ¡Vroom vroom!"  # Extender el método padre
  end
end

class Motocicleta < Vehiculo
  def arrancar
    "La motocicleta #{@marca} rugió al arrancar"
  end
  
  def hacer_caballito
    "¡Caballito en la #{@marca}!"
  end
end
```

### 2. Módulos y Mixins

Los módulos permiten compartir código entre clases:

```ruby
module Conducible
  def acelerar
    "Acelerando..."
  end
  
  def frenar
    "Frenando..."
  end
end

module Electrico
  def cargar_bateria
    "Cargando batería eléctrica..."
  end
  
  def nivel_bateria
    @bateria ||= 100
  end
end

class CocheElectrico < Vehiculo
  include Conducible
  include Electrico
  
  def initialize(marca, modelo, año)
    super(marca, modelo, año)
    @bateria = 100
  end
  
  def arrancar
    if nivel_bateria > 10
      "Arrancando silenciosamente..."
    else
      "Batería baja, necesita carga"
    end
  end
end
```

### 3. Polimorfismo

Diferentes objetos responden al mismo mensaje de manera diferente:

```ruby
class Animal
  def hacer_sonido
    "Algún sonido"
  end
end

class Perro < Animal
  def hacer_sonido
    "¡Guau guau!"
  end
end

class Gato < Animal
  def hacer_sonido
    "¡Miau!"
  end
end

class Vaca < Animal
  def hacer_sonido
    "¡Muuu!"
  end
end

# Polimorfismo en acción
animales = [Perro.new, Gato.new, Vaca.new]
animales.each { |animal| puts animal.hacer_sonido }
```

### 4. Patrones de Diseño Básicos

#### Singleton
```ruby
class ConfiguracionApp
  @@instancia = nil
  
  private_class_method :new
  
  def self.instancia
    @@instancia ||= new
  end
  
  def initialize
    @configuraciones = {}
  end
  
  def establecer(clave, valor)
    @configuraciones[clave] = valor
  end
  
  def obtener(clave)
    @configuraciones[clave]
  end
end
```

#### Factory
```ruby
class FabricaVehiculos
  def self.crear_vehiculo(tipo, marca, modelo, año)
    case tipo.downcase
    when 'coche'
      Coche.new(marca, modelo, año, 4)
    when 'motocicleta'
      Motocicleta.new(marca, modelo, año)
    when 'electrico'
      CocheElectrico.new(marca, modelo, año)
    else
      raise "Tipo de vehículo no reconocido: #{tipo}"
    end
  end
end
```

## Ejercicios Prácticos

Ve al archivo `ejercicios.rb` para practicar los conceptos aprendidos.

## Proyecto del Módulo

Ve al archivo `proyecto_juego_rpg.rb` para completar el proyecto de este módulo.