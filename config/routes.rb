Rails.application.routes.draw do
  get "sub_tasks/create"
  get "sub_tasks/update"
  get "sub_tasks/destroy"
  get "pages/home"
  devise_for :users, controllers: {
    registrations: "users/registrations"
  }

  # Authenticated routes
  authenticated :user do
    root "dashboard#index", as: :authenticated_root

    resources :goals do
      member do
        patch :activate
      end
      resources :tasks do
        resources :sub_tasks, only: [ :create, :update, :destroy ]
      end
      resources :not_to_dos, only: [ :index, :new, :create, :update, :destroy ]
    end

    resources :daily_statuses, only: [ :create, :update ]
    resources :notes, only: [ :index, :create, :show, :destroy ]
    resources :badges, only: [ :index ]
    resources :streaks, only: [ :index ]

    get "today", to: "dashboard#index"
    get "progress", to: "dashboard#progress"
  end

  # Public root
  root "pages#home"

  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
end
