Rails.application.routes.draw do
  root to: 'home#index' # 後で作成するコントローラー名に変更してください
  devise_for :users
end