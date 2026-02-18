class AddOrdersCountToCustomer < ActiveRecord::Migration[8.1]
  def change
    add_column :customers, :orders_count, :integer
  end
end
