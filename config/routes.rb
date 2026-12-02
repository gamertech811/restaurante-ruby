Rails.application.routes.draw do
  devise_for :users
  get "dezporcentos/index"
  get "dezporcento/index"
  get "pagamentos/show"
  get "pagamentos/index"
  get "comandas/index"
  get "comandas/show"
  resources :produtos

  namespace :admin do
    get "users/index"
    get "users/edit"
  resources :users, only: [:index, :edit, :update, :destroy]
  end
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  root "pratos#index"
  resources :pratos, only: %i[index show new create destroy edit update]
  resources :pedidos, only: %i[index show new create destroy]
  resources :comandas, only: [:index, :show]
  resources :pagamentos, only: %i[index show new create]
  resources :dezporcentos, only: [:index]
end
