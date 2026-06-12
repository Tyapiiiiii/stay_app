class ReservationsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_room, only: [:new, :create, :confirm]

  def index
    # ログイン中のユーザーの予約のみを取得する
    @reservations = current_user.reservations.includes(:room).order(created_at: :desc)
  end

  def new
    @reservation = @room.reservations.build
  end

  def confirm
    @reservation = @room.reservations.build(reservation_params)
    @reservation.user = current_user
    
    # ここで合計金額を計算
    days = (@reservation.checkout_date - @reservation.checkin_date).to_i
    @reservation.total_price = days * @reservation.number_of_people * @room.price

    # バリデーションチェック（エラーがあれば入力画面へ戻す）
    if @reservation.invalid?
      render :new, status: :unprocessable_entity
    end
  end


  def create
    @reservation = @room.reservations.build(reservation_params)
    @reservation.user = current_user
    
    # 念のためここでも再計算（セキュリティのため）
    days = (@reservation.checkout_date - @reservation.checkin_date).to_i
    @reservation.total_price = days * @reservation.number_of_people * @room.price

    if @reservation.save
      redirect_to reservations_path, notice: "予約が完了しました"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    @reservation = Reservation.find(params[:id])
    @reservation.destroy
    redirect_to reservations_path, notice: "予約をキャンセルしました"
  end

  def confirm_destroy
   @reservation = Reservation.find(params[:id])
  end

  private

  def set_room
    @room = Room.find(params[:room_id])
  end

  def reservation_params
    params.require(:reservation).permit(:checkin_date, :checkout_date, :number_of_people)
  end
end