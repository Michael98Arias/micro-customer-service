require 'rails_helper'

RSpec.describe "Customers API", type: :request do
  before(:each) do
    Customer.destroy_all

    @customers = [
      Customer.create!(name: 'Ana López',   email: 'ana@test.com',   phone: '3171234567', orders_count: 5, address: 'Calle 123, Bogotá'),
      Customer.create!(name: 'Juan Pérez',  email: 'juan@test.com',  phone: '3009876543', orders_count: 2, address: 'Carrera 45 #12-34, Medellín'),
      Customer.create!(name: 'María Gómez', email: 'maria@test.com', phone: '3105556666', orders_count: 0, address: 'Calle 78 #56-90, Cali')
    ]
  end

  describe "GET /customers" do
    it "returns all customers with only id, name, address and orders_count" do
      get "/customers"
      expect(response).to have_http_status(:success)

      json = JSON.parse(response.body) # o json_response si quieres usar el helper
      expect(json.size).to eq(3)

      json.each do |c|
        expect(c.keys).to contain_exactly("id", "name", "address", "orders_count")
      end
    end
  end

  describe "GET /customers/:id" do
    context "when the customer exists" do
      it "returns the customer" do
        customer = @customers.first   # <-- aquí usamos @customers
        get "/customers/#{customer.id}"
        expect(response).to have_http_status(:success)

        json = JSON.parse(response.body) # o json_response
        expect(json["id"]).to eq(customer.id)
        expect(json["name"]).to eq(customer.name)
        expect(json["address"]).to eq(customer.address)
        expect(json["orders_count"]).to eq(customer.orders_count)
      end
    end

    context "when the customer does not exist" do
      it "returns a 404 error" do
        get "/customers/9999"
        expect(response).to have_http_status(:not_found)

        json = JSON.parse(response.body) # o json_response
        expect(json["error"]).to eq("Cliente no encontrado")
      end
    end
  end
end
