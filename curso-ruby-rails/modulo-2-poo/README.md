# Módulo 2: Programación Orientada a Objetos (OOP)

## Duración: Semanas 3 y 4

### Objetivos del Módulo

- Entender cómo se estructura **código reutilizable y escalable**
- Dominar los conceptos fundamentales de **Object-Oriented Programming (OOP)**
- Aprender a crear **classes (clases)** y **objects (objetos)**
- Practicar **encapsulation (encapsulación)**, **inheritance (herencia)** y **polymorphism (polimorfismo)**
- Desarrollar habilidades para diseñar arquitecturas de código sostenibles

## Contenido Teórico

### 1. ¿Qué es la Programación Orientada a Objetos?

La **Object-Oriented Programming (OOP)** es un paradigma de programación que organiza el código en **objects (objetos)** - entidades que combinan datos (**attributes/atributos**) y comportamientos (**methods/métodos**).

**Conceptos fundamentales:**
- **Class (Clase)**: Blueprint o template para crear objects
- **Object (Objeto)**: Instance (instancia) de una class
- **Attribute (Atributo)**: Characteristic o property del object
- **Method (Método)**: Action que puede realizar el object

**Principios de OOP:**
- **Encapsulation (Encapsulación)**: Ocultar detalles internos y exponer solo lo necesario
- **Inheritance (Herencia)**: Crear nuevas classes basadas en classes existentes
- **Polymorphism (Polimorfismo)**: Diferentes objects pueden responder al mismo message de manera diferente
- **Abstraction (Abstracción)**: Simplificar complex systems enfocándose en características esenciales

### 2. Creating Your First Class (Creando tu Primera Clase)

```ruby
# Basic class definition (Definición básica de clase)
class Student
  # Constructor method (Método constructor)
  def initialize(name, age, major)
    @name = name      # Instance variable (variable de instancia)
    @age = age
    @major = major
  end
  
  # Instance method (Método de instancia)
  def introduce
    "Hi, I'm #{@name}, #{@age} years old, studying #{@major}"
  end
  
  # Another instance method (Otro método de instancia)
  def graduate
    @graduated = true
    "Congratulations! #{@name} has graduated!"
  end
end

# Creating objects (Creando objetos)
student_1 = Student.new("Ana", 20, "Computer Science")
student_2 = Student.new("Luis", 22, "Engineering")

puts student_1.introduce
puts student_2.graduate
```

### 3. Attributes: Getters and Setters (Atributos: Getters y Setters)

```ruby
class Product
  # Manual getter and setter (Getter y setter manual)
  def initialize(name, price, category)
    @name = name
    @price = price
    @category = category
  end
  
  # Getter method (Método getter)
  def name
    @name
  end
  
  # Setter method (Método setter)
  def price=(new_price)
    if new_price > 0
      @price = new_price
    else
      puts "Error: Price must be positive"
    end
  end
  
  def price
    @price
  end
end

# Using attr_ methods (Usando métodos attr_)
class BetterProduct
  # Read-only attributes (Atributos de solo lectura)
  attr_reader :id, :created_at
  
  # Write-only attributes (Atributos de solo escritura)
  attr_writer :description
  
  # Read-write attributes (Atributos de lectura y escritura)
  attr_accessor :name, :price, :category, :in_stock
  
  def initialize(id, name, price)
    @id = id
    @name = name
    @price = price
    @category = "Uncategorized"
    @in_stock = true
    @created_at = Time.now
  end
  
  def formatted_price
    "$#{@price.round(2)}"
  end
  
  def available?
    @in_stock && @price > 0
  end
end

# Creating and using objects (Creando y usando objetos)
product = BetterProduct.new(1, "Ruby Book", 29.99)
product.category = "Books"
puts "Product: #{product.name} - #{product.formatted_price}"
puts "Available: #{product.available?}"
```

### 4. Instance vs Class Methods (Métodos de Instancia vs Métodos de Clase)

```ruby
class Counter
  # Class variable (Variable de clase)
  @@total_counters = 0
  
  def initialize(initial_value = 0)
    @value = initial_value
    @@total_counters += 1
  end
  
  # Instance methods (Métodos de instancia)
  def increment
    @value += 1
  end
  
  def decrement
    @value -= 1
  end
  
  def current_value
    @value
  end
  
  # Class methods (Métodos de clase)
  def self.total_counters
    @@total_counters
  end
  
  def self.reset_all_counters
    @@total_counters = 0
  end
  
  # Alternative syntax for class methods (Sintaxis alternativa para métodos de clase)
  class << self
    def create_batch(count)
      counters = []
      count.times { counters << Counter.new }
      counters
    end
  end
end

# Usage examples (Ejemplos de uso)
counter_1 = Counter.new(5)
counter_2 = Counter.new(10)

puts counter_1.current_value         # Instance method (Método de instancia)
puts Counter.total_counters          # Class method (Método de clase)

batch = Counter.create_batch(3)
puts "Created #{batch.length} counters"
```

### 5. Encapsulation and Privacy (Encapsulación y Privacidad)

```ruby
class BankAccount
  attr_reader :account_number, :account_holder
  
  def initialize(account_number, account_holder, initial_balance = 0)
    @account_number = account_number
    @account_holder = account_holder
    @balance = initial_balance
    @transaction_history = []
  end
  
  # Public methods (Métodos públicos)
  def check_balance
    @balance
  end
  
  def deposit(amount)
    if valid_amount?(amount)
      @balance += amount
      add_transaction("Deposit", amount)
      "Deposited #{format_currency(amount)}. New balance: #{format_currency(@balance)}"
    else
      "Invalid deposit amount"
    end
  end
  
  def withdraw(amount)
    if valid_amount?(amount) && sufficient_funds?(amount)
      @balance -= amount
      add_transaction("Withdrawal", amount)
      "Withdrew #{format_currency(amount)}. New balance: #{format_currency(@balance)}"
    else
      "Invalid withdrawal: insufficient funds or invalid amount"
    end
  end
  
  def transaction_history
    @transaction_history.last(5)  # Show only last 5 transactions
  end
  
  private  # Everything below is private (Todo lo que está abajo es privado)
  
  def valid_amount?(amount)
    amount.is_a?(Numeric) && amount > 0
  end
  
  def sufficient_funds?(amount)
    @balance >= amount
  end
  
  def format_currency(amount)
    "$#{amount.round(2)}"
  end
  
  def add_transaction(type, amount)
    @transaction_history << {
      type: type,
      amount: amount,
      timestamp: Time.now,
      balance: @balance
    }
  end
end

# Usage (Uso)
account = BankAccount.new("123456", "John Doe", 1000)
puts account.deposit(500)
puts account.withdraw(200)
puts account.check_balance
# puts account.format_currency(100)  # This would cause an error (Esto causaría un error)
```

### 6. Inheritance (Herencia)

```ruby
# Base class (Clase base)
class Vehicle
  attr_accessor :brand, :model, :year, :color
  
  def initialize(brand, model, year)
    @brand = brand
    @model = model
    @year = year
    @color = "White"  # Default color (Color por defecto)
  end
  
  def start_engine
    "The #{@brand} #{@model} engine is starting..."
  end
  
  def stop_engine
    "The #{@brand} #{@model} engine has stopped."
  end
  
  def vehicle_info
    "#{@year} #{@brand} #{@model} (#{@color})"
  end
end

# Derived class (Clase derivada)
class Car < Vehicle
  attr_accessor :number_of_doors, :fuel_type
  
  def initialize(brand, model, year, number_of_doors)
    super(brand, model, year)  # Call parent constructor (Llamar al constructor padre)
    @number_of_doors = number_of_doors
    @fuel_type = "Gasoline"
  end
  
  # Override parent method (Sobrescribir método padre)
  def start_engine
    "#{super} Ready to drive!"  # Extend parent method (Extender método padre)
  end
  
  # Car-specific method (Método específico del coche)
  def honk_horn
    "Beep beep! 🚗"
  end
  
  def vehicle_info
    "#{super} - #{@number_of_doors} doors, #{@fuel_type}"
  end
end

class Motorcycle < Vehicle
  attr_accessor :engine_displacement
  
  def initialize(brand, model, year, engine_displacement)
    super(brand, model, year)
    @engine_displacement = engine_displacement
  end
  
  def start_engine
    "The #{@brand} motorcycle roars to life! 🏍️"
  end
  
  def wheelie
    "Performing a wheelie on the #{@brand}!"
  end
end

# Usage examples (Ejemplos de uso)
car = Car.new("Toyota", "Camry", 2023, 4)
motorcycle = Motorcycle.new("Honda", "CBR", 2023, 600)

puts car.start_engine
puts car.honk_horn
puts car.vehicle_info

puts motorcycle.start_engine
puts motorcycle.wheelie
```

### 7. Polymorphism (Polimorfismo)

```ruby
# Base class (Clase base)
class Animal
  attr_reader :name, :species
  
  def initialize(name, species)
    @name = name
    @species = species
  end
  
  def make_sound
    "Some generic animal sound"
  end
  
  def move
    "The animal moves"
  end
end

# Derived classes (Clases derivadas)
class Dog < Animal
  def initialize(name, breed)
    super(name, "Dog")
    @breed = breed
  end
  
  def make_sound
    "Woof! Woof! 🐕"
  end
  
  def move
    "The dog runs and plays"
  end
  
  def fetch
    "#{@name} fetches the ball!"
  end
end

class Cat < Animal
  def initialize(name, breed)
    super(name, "Cat")
    @breed = breed
  end
  
  def make_sound
    "Meow! 🐱"
  end
  
  def move
    "The cat moves gracefully"
  end
  
  def climb
    "#{@name} climbs up the tree!"
  end
end

class Bird < Animal
  def initialize(name, species)
    super(name, species)
  end
  
  def make_sound
    "Tweet tweet! 🐦"
  end
  
  def move
    "The bird flies through the sky"
  end
  
  def fly
    "#{@name} soars high in the sky!"
  end
end

# Polymorphism in action (Polimorfismo en acción)
animals = [
  Dog.new("Buddy", "Golden Retriever"),
  Cat.new("Whiskers", "Persian"),
  Bird.new("Tweety", "Canary"),
  Dog.new("Max", "German Shepherd")
]

puts "Animal Sounds Concert (Concierto de Sonidos de Animales):"
animals.each do |animal|
  puts "#{animal.name} (#{animal.species}): #{animal.make_sound}"
end

puts "\nAnimal Movement Show (Espectáculo de Movimiento de Animales):"
animals.each do |animal|
  puts "#{animal.name}: #{animal.move}"
end
```

### 8. Constants and Class Variables (Constantes y Variables de Clase)

```ruby
class MathCalculator
  # Constants (Constantes)
  PI = 3.14159
  E = 2.71828
  GOLDEN_RATIO = 1.618
  
  # Class variable (Variable de clase)
  @@calculation_count = 0
  
  def initialize
    @@calculation_count += 1
  end
  
  # Class methods for mathematical operations (Métodos de clase para operaciones matemáticas)
  def self.circle_area(radius)
    @@calculation_count += 1
    PI * radius ** 2
  end
  
  def self.circle_circumference(radius)
    @@calculation_count += 1
    2 * PI * radius
  end
  
  def self.rectangle_area(length, width)
    @@calculation_count += 1
    length * width
  end
  
  def self.total_calculations
    @@calculation_count
  end
  
  def self.reset_counter
    @@calculation_count = 0
  end
end

# Using constants and class methods (Usando constantes y métodos de clase)
puts "Pi value: #{MathCalculator::PI}"
puts "Circle area (radius 5): #{MathCalculator.circle_area(5)}"
puts "Rectangle area (10x6): #{MathCalculator.rectangle_area(10, 6)}"
puts "Total calculations performed: #{MathCalculator.total_calculations}"
```

## Conceptos Clave del Módulo

- **Class (Clase)**: Template para crear objects con shared attributes y methods
- **Object (Objeto)**: Instance de una class con specific data
- **Instance Variable (Variable de Instancia)**: Variable que pertenece a un specific object (@variable)
- **Class Variable (Variable de Clase)**: Variable compartida por todas las instances (@@variable)
- **Instance Method (Método de Instancia)**: Method que opera en un specific object
- **Class Method (Método de Clase)**: Method que pertenece a la class misma (self.method)
- **Encapsulation (Encapsulación)**: Hiding internal details y controlling access
- **Inheritance (Herencia)**: Creating new classes based on existing ones
- **Polymorphism (Polimorfismo)**: Same interface, different implementations
- **super**: Keyword para call parent class methods

## Ejercicios Prácticos

Ve al archivo `ejercicios.rb` para practicar los conceptos aprendidos.

## Proyecto del Módulo

Ve al archivo `proyecto_sistema_biblioteca.rb` para completar el proyecto de este módulo.