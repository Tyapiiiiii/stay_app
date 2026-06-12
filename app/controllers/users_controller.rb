# app/controllers/users_controller.rb
class UsersController < ApplicationController
  # ログインしている人だけアクセスできるようにする
  before_action :authenticate_user!

  def show
    @user = User.find(params[:id])
  end

  def edit_profile
    @user = current_user
  end

  def update_profile
    @user = current_user
    if @user.update(user_params)
      redirect_to users_show_path, notice: "プロフィールを更新しました" # 更新後に表示画面へ戻す
    else
      render :edit_profile
    end
  end

  def account_settings
    @user = current_user
  end

  private

  def user_params
    params.require(:user).permit(:name, :avatar, :introduction)
  end
end