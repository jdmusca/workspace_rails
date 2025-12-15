Rails.application.routes.draw do
  get "profiles/show"

  root "home#index"
  get "profile", to: "profiles#show", as: :profile
  get "profile/edit", to: "profiles#edit", as: :edit_profile
  patch "profile", to: "profiles#update"

  get "/home", to: "home#index"

  resources :sophianes

  mount RailsAdmin::Engine => '/admin', as: 'rails_admin'

  resources :posts do
    resources :comments, only: :create
  end

  # 🔥 ROUTE POUR LIKER UN COMMENTAIRE
  post "comments/:id/like", to: "comments#like", as: :like_comment

  get "up" => "rails/health#show", as: :rails_health_check
  
  devise_for :users
end
