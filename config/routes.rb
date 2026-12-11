Rails.application.routes.draw do
  get "users/show"
  get "users/edit"
  devise_for :users

  root "users#show"

  get "mypage", to: "users#show", as: :mypage
  get "profile/edit", to: "users#edit", as: :edit_profile
  patch "profile", to: "users#update", as: :profile

  resources :posts, only: [:index, :show, :new, :create]
end