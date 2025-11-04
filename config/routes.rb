Rails.application.routes.draw do
  mount Rswag::Ui::Engine => "/api-docs"
  mount Rswag::Api::Engine => "/api-docs"

  get "authors/index"
  get "authors/create"
  get "authors/update"
  get "authors/destroy"
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  resources :authors do
    resources :books
  end


resources :books do
  resources :reviews, only: [:create]
end

post "/signup", to: "users#create"
post "/login", to: "sessions#create"
delete "/logout", to: "sessions#logout" # logout
  # Defines the root path route ("/")
  # root "posts#index"
end
