Rails.application.routes.draw do
  get "home/index"
  root to: 'home#index'
  devise_for :users

  resources :rooms do
    collection do
      get 'search'
    end
  end
end