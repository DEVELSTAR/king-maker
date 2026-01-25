Rails.application.routes.draw do
  get "pages/home"

  devise_for :users, controllers: {
    registrations: "users/registrations"
  }

  # Admin Routes
  authenticated :user, ->(u) { u.admin? } do
    root "admin/users#index", as: :admin_root
    namespace :admin do
      resources :users
    end
  end

  # Standard User Routes
  authenticated :user, ->(u) { !u.admin? } do
    root "dashboard#index", as: :authenticated_root

    resources :goals do
      member do
        patch :activate
      end
      resources :tasks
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

  # Health check
  get "up" => "rails/health#show", as: :rails_health_check
end
