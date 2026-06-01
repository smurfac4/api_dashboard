Rails.application.routes.draw do
  root "home#index"
  get "/api" => "home#api"

  devise_for :users

  namespace :api do
    namespace :v1 do
      resources :users, only: [:index, :show, :create, :update] do
        collection do
          post :authenticate
          post :refresh_token
        end
      end

      resources :organizations, only: [:index, :show, :create, :update, :destroy] do
        resources :teams, only: [:index, :create, :destroy]
        resources :dashboards, only: [:index, :create, :update, :destroy]
        resources :reports, only: [:index, :show, :create]
      end

      resources :api_keys, only: [:index, :create, :destroy]
      resources :integrations, only: [:index, :show, :create, :update] do
        member do
          post :test_connection
          post :sync_data
        end
      end

      resources :data_sources, only: [:index, :create, :update, :destroy] do
        member do
          post :fetch_data
        end
      end
    end
  end

  namespace :admin do
    root "dashboard#index"
    resources :users
    resources :organizations
    resources :integrations
    resources :audit_logs, only: [:index, :show]
  end

  get "up" => "rails/health#show", as: :rails_health_check
end
