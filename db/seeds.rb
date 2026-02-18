# This file should contain all the record creation needed to seed the database with its default values.
# The data can then be loaded with `bin/rails db:seed`.

customers = [
  { name: 'Ana López',   email: 'ana@test.com',   phone: '3171234567', orders_count: 5, address: 'Calle 123, Bogotá' },
  { name: 'Juan Pérez',  email: 'juan@test.com',  phone: '3009876543', orders_count: 2, address: 'Carrera 45 #12-34, Medellín' },
  { name: 'María Gómez', email: 'maria@test.com', phone: '3105556666', orders_count: 0, address: 'Calle 78 #56-90, Cali' }
]

customers.each do |attrs|
  Customer.find_or_create_by(email: attrs[:email]) do |customer|
    customer.name         = attrs[:name]
    customer.phone        = attrs[:phone]
    customer.orders_count = attrs[:orders_count]
    customer.address      = attrs[:address]
  end
end
