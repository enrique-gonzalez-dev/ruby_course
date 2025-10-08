# Guía de Instalación y Uso de Ruby

## 📦 Instalación de Ruby

### macOS

#### Opción 1: Usando Homebrew (Recomendado)

1. **Instalar Homebrew** (si no lo tienes):
```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

2. **Instalar Ruby**:
```bash
brew install ruby
```

3. **Agregar Ruby al PATH** (añadir al final de `~/.zshrc` o `~/.bash_profile`):
```bash
export PATH="/opt/homebrew/bin:$PATH"
export PATH="/opt/homebrew/opt/ruby/bin:$PATH"
```

4. **Recargar el terminal**:
```bash
source ~/.zshrc
```

#### Opción 2: Usando rbenv (Para gestionar múltiples versiones)

1. **Instalar rbenv**:
```bash
brew install rbenv ruby-build
```

2. **Configurar rbenv**:
```bash
echo 'eval "$(rbenv init - zsh)"' >> ~/.zshrc
source ~/.zshrc
```

3. **Instalar Ruby**:
```bash
rbenv install 3.2.0
rbenv global 3.2.0
```

### Windows

#### Opción 1: RubyInstaller (Recomendado)

1. Ve a [RubyInstaller.org](https://rubyinstaller.org/)
2. Descarga la versión más reciente con DEVKIT
3. Ejecuta el instalador
4. Marca "Add Ruby executables to your PATH"
5. Instala MSYS2 cuando se te solicite

#### Opción 2: Windows Subsystem for Linux (WSL)

1. **Instalar WSL2**:
```bash
wsl --install
```

2. **Abrir Ubuntu terminal**
3. **Seguir instrucciones de Linux**

### Linux (Ubuntu/Debian)

```bash
# Actualizar el sistema
sudo apt update

# Instalar dependencias
sudo apt install git curl libssl-dev libreadline-dev zlib1g-dev \
autoconf bison build-essential libyaml-dev libreadline-dev \
libncurses5-dev libffi-dev libgdbm-dev

# Instalar rbenv
curl -fsSL https://github.com/rbenv/rbenv-installer/raw/HEAD/bin/rbenv-installer | bash

# Configurar rbenv
echo 'export PATH="$HOME/.rbenv/bin:$PATH"' >> ~/.bashrc
echo 'eval "$(rbenv init -)"' >> ~/.bashrc
source ~/.bashrc

# Instalar Ruby
rbenv install 3.2.0
rbenv global 3.2.0
```

## ✅ Verificar la Instalación

Abre una nueva terminal y ejecuta:

```bash
ruby --version
# Debería mostrar algo como: ruby 3.2.0 (2022-12-25)

gem --version
# Debería mostrar la versión de RubyGems

irb --version
# Debería mostrar la versión de IRB
```

## 🚀 Usar la Consola Interactiva de Ruby (IRB)

### ¿Qué es IRB?

IRB (Interactive Ruby) es una consola interactiva que te permite ejecutar código Ruby línea por línea. Es perfecta para:

- Probar código rápidamente
- Experimentar con Ruby
- Hacer cálculos
- Aprender nuevos conceptos

### Iniciar IRB

```bash
irb
```

Verás algo como:
```
irb(main):001:0>
```

### Comandos Básicos de IRB

#### Operaciones Matemáticas
```ruby
irb(main):001:0> 2 + 3
=> 5

irb(main):002:0> 10 * 5
=> 50

irb(main):003:0> 15 / 3
=> 5
```

#### Variables
```ruby
irb(main):004:0> nombre = "Juan"
=> "Juan"

irb(main):005:0> edad = 25
=> 25

irb(main):006:0> puts "Hola #{nombre}, tienes #{edad} años"
Hola Juan, tienes 25 años
=> nil
```

#### Arrays y Hashes
```ruby
irb(main):007:0> frutas = ["manzana", "banana", "naranja"]
=> ["manzana", "banana", "naranja"]

irb(main):008:0> frutas[0]
=> "manzana"

irb(main):009:0> persona = {nombre: "Ana", edad: 30}
=> {:nombre=>"Ana", :edad=>30}
```

### Comandos Útiles de IRB

- **`exit`** o **`quit`**: Salir de IRB
- **`clear`**: Limpiar la pantalla
- **`help`**: Mostrar ayuda
- **`_`**: Referencia al último resultado
- **`history`**: Ver historial de comandos

### Ejemplos Prácticos en IRB

#### 1. Calculadora
```ruby
irb(main):001:0> precio = 19.99
=> 19.99

irb(main):002:0> cantidad = 3
=> 3

irb(main):003:0> subtotal = precio * cantidad
=> 59.97

irb(main):004:0> impuestos = subtotal * 0.21
=> 12.5937

irb(main):005:0> total = subtotal + impuestos
=> 72.5637
```

#### 2. Manipulación de Strings
```ruby
irb(main):006:0> mensaje = "hola mundo"
=> "hola mundo"

irb(main):007:0> mensaje.upcase
=> "HOLA MUNDO"

irb(main):008:0> mensaje.capitalize
=> "Hola mundo"

irb(main):009:0> mensaje.length
=> 10
```

#### 3. Arrays
```ruby
irb(main):010:0> numeros = [1, 2, 3, 4, 5]
=> [1, 2, 3, 4, 5]

irb(main):011:0> numeros.each { |n| puts n * 2 }
2
4
6
8
10
=> [1, 2, 3, 4, 5]

irb(main):012:0> numeros.sum
=> 15
```

## 📝 Ejecutar Archivos Ruby

### Crear un archivo
```bash
touch mi_programa.rb
```

### Escribir código en el archivo
```ruby
# mi_programa.rb
puts "¡Hola desde un archivo Ruby!"

nombre = "Estudiante"
puts "Bienvenido #{nombre} al curso"

# Calcular algo
numeros = [1, 2, 3, 4, 5]
suma = numeros.sum
puts "La suma de #{numeros} es #{suma}"
```

### Ejecutar el archivo
```bash
ruby mi_programa.rb
```

## 🛠️ Herramientas Adicionales

### Instalar Gems (Librerías de Ruby)

```bash
# Instalar una gem
gem install colorize

# Ver gems instaladas
gem list

# Actualizar gems
gem update
```

### Usar Gems en IRB
```ruby
irb(main):001:0> require 'colorize'
=> true

irb(main):002:0> puts "Texto en rojo".red
# El texto aparecerá en rojo (si tu terminal lo soporta)
```

## 🐛 Solución de Problemas Comunes

### Problema: "ruby: command not found"
**Solución**: Ruby no está en el PATH
```bash
# Verificar dónde está Ruby
which ruby

# Agregar al PATH (ejemplo para macOS con Homebrew)
echo 'export PATH="/opt/homebrew/bin:$PATH"' >> ~/.zshrc
source ~/.zshrc
```

### Problema: Versión antigua de Ruby
**Solución**: Actualizar Ruby
```bash
# Con rbenv
rbenv install 3.2.0
rbenv global 3.2.0

# Con Homebrew (macOS)
brew upgrade ruby
```

### Problema: Permisos en Windows
**Solución**: Ejecutar como administrador o usar WSL

### Problema: IRB no responde
**Solución**:
- Presiona `Ctrl+C` para cancelar la operación actual
- Usa `exit` para salir y volver a entrar

## 📚 Próximos Pasos

Una vez que tengas Ruby funcionando:

1. **Practica en IRB** con los ejercicios del Módulo 1-2
2. **Ejecuta los archivos** de ejemplo de cada módulo
3. **Experimenta** con código propio
4. **Instala un editor** como Visual Studio Code con la extensión de Ruby

## 🎯 Verificación Final

Ejecuta este mini-test en IRB para asegurarte de que todo funciona:

```ruby
# Copia y pega línea por línea en IRB
puts "✅ IRB funciona correctamente"

nombre = "#{ENV['USER'] || 'Estudiante'}"
puts "👋 Hola #{nombre}!"

version = RUBY_VERSION
puts "🎉 Ruby versión: #{version}"

numeros = (1..5).to_a
suma = numeros.sum
puts "🧮 Calculando: #{numeros.join(' + ')} = #{suma}"

puts "🚀 ¡Listo para empezar el curso!"
```

Si todo funciona correctamente, ¡estás listo para comenzar con el curso! 🎉