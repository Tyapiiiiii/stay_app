class ApplicationController < ActionController::Base
  # deviseのコントローラーが動く前に実行する
  before_action :configure_permitted_parameters, if: :devise_controller?

  protected

  def configure_permitted_parameters
    # 新規登録時にnameを許可する
    devise_parameter_sanitizer.permit(:sign_up, keys: [:name])
    # アカウント編集時にnameを許可する
    devise_parameter_sanitizer.permit(:account_update, keys: [:name])
  end
end