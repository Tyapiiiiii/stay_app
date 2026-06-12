class RoomsController < ApplicationController
  before_action :authenticate_user!, only: [:new, :create]

  def index
    @rooms = Room.all
  end

  def new
    @room = Room.new
  end

  def create
    @room = current_user.rooms.build(room_params)
    if @room.save
      redirect_to rooms_path, notice: "施設を登録しました"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
   @room = Room.find(params[:id])
  end

  private

  def room_params
    params.require(:room).permit(:name, :introduction, :price, :address, :image)
  end
end