Rails.application.routes.draw do
  get "home/index"
  root to: 'home#index' # 後で作成するコントローラー名に変更してください
  devise_for :users
  resources :rooms

  resources :rooms do
  collection do
    get 'search' 
  end
end