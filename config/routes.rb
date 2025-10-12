Rails.application.routes.draw do
  resource :session, only: [ :new, :create, :destroy ]
  resources :passwords, param: :token
  resources :links, only: [ :index, :new, :create, :edit, :update, :destroy ]

  # rotas para signup **antes do catch-all**
  get  "/sign_up", to: "users#new",  as: :sign_up
  post "/sign_up", to: "users#create"

  # rota root
  root "sessions#new"

  get "up" => "rails/health#show", as: :rails_health_check

  # rota pública para redirecionamento (sempre por último)
  get "/:code", to: "redirects#show", as: :short
end
