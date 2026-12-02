Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  root "site#index"
  get "/about", to: "site#about"

  resources :cities, path: "ciudades", only: [ :index, :show ]

  get "/:id", to: "cities#versus", as: :versus, constraints: { id: /[^\/]+-versus-[^\/]+/ }
end
