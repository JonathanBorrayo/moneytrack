Rails.application.routes.draw do
  root "dashboard#show"
  devise_for :users
  resources :movements, only: [:index, :new, :create]

  get "up" => "rails/health#show", as: :rails_health_check
end
