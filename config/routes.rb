Rails.application.routes.draw do
  devise_for :users
  root "rooms#index"

  get 'users/show', to: 'users#show', as: 'users_show' # プロフィール確認画面
  get 'users/edit_profile', to: 'users#edit_profile', as: 'edit_profile' # 編集画面
  patch 'users/update_profile', to: 'users#update_profile', as: 'update_profile' # 更新処理
  get 'users/account_settings', to: 'users#account_settings', as: 'account_settings' # アカウント確認用

  resources :rooms do
    collection do
      get :search
    end
    # 予約作成はここでOK
    resources :reservations, only: [:new, :create] do
      collection do
        post :confirm
      end
    end
  end
  
  resources :reservations, only: [:index, :edit, :update, :destroy] do
    member do
      get :confirm_destroy
    end
  end
end