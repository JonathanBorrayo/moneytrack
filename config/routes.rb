Rails.application.routes.draw do
  root "dashboard#show"
  devise_for :users
  resources :movements, except: [ :show ]
  resources :budgets, except: [ :show ]

  get "up" => "rails/health#show", as: :rails_health_check
end
