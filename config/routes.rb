Rails.application.routes.draw do
  devise_for :users
  root "rooms#index"

  resources :rooms do
    collection do
      get :search
    end
    # 予約機能のネスト（入力→確認の流れ）
    resources :reservations, only: [:new, :create] do
      collection do
        post :confirm
      end
      member do
       get :confirm_destroy 
     end
    end
  end

  # 予約一覧・編集・削除など
  resources :reservations, only: [:index, :edit, :update, :destroy]
end