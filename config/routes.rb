Rails.application.routes.draw do
  resources :customers, only: [ :index, :show ]

  get "up" => "rails/health#show", as: :rails_health_check
  get "/customers", to: "customers#index"
end
