Rails.application.routes.draw do
  devise_for :users
  root "rooms#index"
  
  resources :rooms do
    # 検索機能のため
    collection do
      get :search
    end
    # 予約機能をネストする
    resources :reservations, only: [:new, :create]
  end
  
  # 予約一覧は個別のパスにするのが一般的です
  resources :reservations, only: [:index, :edit, :update, :destroy]
end