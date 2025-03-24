Rails.application.routes.draw do
  post "signup", to: "authentication#signup"
  post "login", to: "authentication#login"
  delete "logout", to: "authentication#logout"

  resources :posts do
    resources :comments, only: [:create]
  end
  resources :posts, only: [:index, :show, :update, :destroy]
  resources :comments, only: [:update, :destroy]

  # Optionally, mount Sidekiq web UI (protect in production)
  require "sidekiq/web"
  mount Sidekiq::Web => "/sidekiq"
end
