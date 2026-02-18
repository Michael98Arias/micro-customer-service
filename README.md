# Customer Service (customer-service)

**Microservicio para la gestión de clientes en un sistema backend con Rails 8.1.2 y PostgreSQL**

Microservicio que proporciona APIs RESTful para listar y obtener datos de clientes con validación, respuestas JSON estandarizadas y cobertura completa de pruebas. Construido con arquitectura modular usando RSpec, FactoryBot y helpers reutilizables.

---

## ✅ Endpoints Funcionales Validados

* `GET /customers`: Retorna todos los clientes con campos `id`, `name`, `address` y `orders_count`.
* `GET /customers/:id`: Retorna un cliente por ID. Retorna error 404 JSON si no existe.

---

## 💾 Esquema de Base de Datos

**Base de datos PostgreSQL** para información de clientes:

| Campo          | Tipo    | Descripción           |
| -------------- | ------- | --------------------- |
| `id`           | Integer | Clave primaria        |
| `name`         | String  | Nombre del cliente    |
| `email`        | String  | Email del cliente     |
| `phone`        | String  | Teléfono del cliente  |
| `address`      | String  | Dirección del cliente |
| `orders_count` | Integer | Cantidad de pedidos   |

**Datos de prueba por defecto**: Ana López, Juan Pérez, María Gómez.

---

## 🌐 Respuestas JSON Estandarizadas

Estructura JSON consistente en todos los endpoints:

* Solo campos relevantes para optimizar tamaño del payload.
* Mensajes de error estandarizados (`"Cliente no encontrado"` para registros inexistentes).

---

## 🧪 Suite de Pruebas

Cobertura completa con pruebas RSpec de request y unitarias usando FactoryBot y módulo JsonHelpers.

```bash
# Ejecutar todas las pruebas
bundle exec rspec

# Ejecutar archivo específico
bundle exec rspec spec/requests/customers_spec.rb
```

---

## 💿 Instalación

```bash
# Clonar repositorio
git clone <URL_DEL_REPOSITORIO>
cd customer-service

# Instalar dependencias
bundle install
```

---

## 🗄️ Configuración de Base de Datos

```bash
# Crear y migrar base de datos
rails db:create db:migrate
rails db:seed

# Entorno de pruebas
RAILS_ENV=test rails db:create db:migrate db:seed
Customer.destroy_all  # Limpiar datos de prueba antes de ejecutar specs
```

---

## 🚀 Ejecución del Microservicio

```bash
# Iniciar servidor Rails en el puerto 3001
rails s -p 3001
```

Endpoints disponibles:

* [http://localhost:3001/customers](http://localhost:3001/customers)
* [http://localhost:3001/customers/:id](http://localhost:3001/customers/:id)

### ⚡ Comando Rails Runner

Para correr consumidores de eventos u tareas específicas:

```bash
rails runner "CustomerEventConsumer.run"
```

Esto permite ejecutar lógica de consumo de eventos fuera del ciclo del servidor Rails, ideal para pruebas o integración con colas de mensajes.

---

## 🔧 Stack Tecnológico

| Tecnología              | Versión | Propósito                                                  |
| ----------------------- | ------- | ---------------------------------------------------------- |
| Ruby                    | 3.4.0   | Runtime                                                    |
| Rails                   | 8.1.2   | Framework web                                              |
| PostgreSQL              | Última  | Base de datos                                              |
| RSpec                   | Última  | Framework de pruebas                                       |
| FactoryBot              | Última  | Generación de datos de prueba                              |

---

## ✨ Funcionalidades Principales

* 🏗️ **Arquitectura Modular**: Patrón MVC de Rails con specs de request separadas y helpers.
* 🧩 **Factories FactoryBot**: Generación rápida de datos de prueba.
* 📊 **JsonHelpers**: Parseo simplificado de JSON en pruebas.
* ✅ **Respuestas Validadas**: Solo campos esenciales en payloads JSON.
* 🧪 **Cobertura Completa**: Casos de éxito y error para todos los endpoints.
* ⚡ **Tareas y Eventos**: Ejecución de consumidores con `rails runner "CustomerEventConsumer.run"`.

---

## 📄 Ejemplos de API

```bash
# Obtener todos los clientes
curl http://localhost:3001/customers

# Obtener cliente específico
curl http://localhost:3001/customers/1
```

Ejemplo de respuesta de error:

```json
{
  "error": "Cliente no encontrado"
}
```

---

## ❗️ Notas Importantes

* Los datos de prueba se reinician antes de cada ejecución de tests.
* Respuestas JSON optimizadas para rendimiento de la API.
* Se recomienda levantar el microservicio en **puerto 3001** para evitar conflictos con otros servicios Rails locales.
