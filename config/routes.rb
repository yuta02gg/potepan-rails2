Rails.application.routes.draw do
  root "rooms#index"

  resources :users, only: [:new, :create, :show, :edit, :update]

  resources :rooms do
    collection do
      get :search
    end
    resources :reservations, only: [:new, :create] do
      collection do
        post :confirm
      end
    end
  end

  resources :reservations, only: [:index]

  get "login", to: "sessions#new"
  post "login", to: "sessions#create"
  delete "logout", to: "sessions#destroy"

  get "up" => "rails/health#show", as: :rails_health_check
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest

  resources :users do
    member do
      get :edit_profile
      patch :update_profile
    end
  end
end
