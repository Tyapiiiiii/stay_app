# app/controllers/users_controller.rb
class UsersController < ApplicationController
  # ログインしている人だけアクセスできるようにする
  before_action :authenticate_user!

  def show
    @user = current_user
  end

  def edit_profile
    @user = current_user
  end

  def account_settings
    @user = current_user
  end
end