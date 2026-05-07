class ReservationsController < ApplicationController

  before_action :authenticate_user
  
  def new
    @room = Room.find(params[:room_id])
    @reservation = Reservation.new
  end

  def create
    @room = Room.find(params[:room_id])
    @reservation = @room.reservations.build(reservation_params)
    @reservation.user = current_user

    if @reservation.save
        redirect_to reservations_path, notice: "予約を登録しました"
    else
        render :new, status: :unprocessable_entity
    end
  end

  def index
    @reservations = current_user.reservations.includes(:room)
  end

  def confirm
    @room = Room.find(params[:room_id])
    @reservation = @room.reservations.build(reservation_params)
    @reservation.user = current_user

    unless @reservation.valid?
        render :new, status: :unprocessable_entity
        return
    end

    @days = (@reservation.check_out - @reservation.check_in).to_i
    @total_price = @room.price * @reservation.people * @days

    render :confirm
  end

  private

  def reservation_params
    params.require(:reservation).permit(:check_in, :check_out, :people)
  end
end
