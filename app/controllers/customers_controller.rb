class CustomersController < ApplicationController
  before_action :set_customer, only: %i[show]

  def index
    @customers = Customer.all
    render json: @customers.as_json(only: [ :id, :name, :address, :orders_count ])
  end

  def show
    render json: @customer.as_json(only: [ :id, :name, :address, :orders_count ])
  end

  private

  def set_customer
    @customer = Customer.find(params[:id])
  rescue ActiveRecord::RecordNotFound
    render json: { error: "Cliente no encontrado" }, status: :not_found
  end
end
