class RoomsController < ApplicationController

  before_action :authenticate_user, except: [:search, :show]
  
  def index
    @rooms = current_user.rooms
  end

  def search
    @rooms = Room.all

    if params[:area].present?
      @rooms = @rooms.where("address LIKE ?", "%#{params[:area]}%")
    end

    if params[:keyword].present?
      @rooms = @rooms.where("name LIKE ? OR description LIKE ?", "%#{params[:keyword]}%", "%#{params[:keyword]}%")
    end
  end

  def show
    @room = Room.find(params[:id])
  end

  def new
    @room = Room.new
  end

  def create
    @room = current_user.rooms.new(room_params)
    Rails.logger.debug params[:room][:image].inspect

    if params[:room][:image].present?
      image = params[:room][:image]
      file_name = "#{SecureRandom.hex}_#{image.original_filename}"
      File.binwrite(Rails.root.join("public/uploads/rooms", file_name), image.read)
      @room.image_name = file_name
    end

    if @room.save
      redirect_to rooms_path, notice: "施設を登録しました"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @room = current_user.rooms.find(params[:id])
  end

  def update
    @room = current_user.rooms.find(params[:id])

    if params[:room][:image].present?
      image = params[:room][:image]
      file_name = "#{SecureRandom.hex}_#{image.original_filename}"
      File.binwrite(Rails.root.join("public/uploads/rooms", file_name), image.read)
      @room.image_name = file_name
    end

    if @room.update(room_params)
      redirect_to room_path(@room), notice: "施設情報を更新しました"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @room = current_user.rooms.find(params[:id])
    @room.destroy
    redirect_to rooms_path, notice: "施設を削除しました"
  end

  private

  def room_params
    params.require(:room).permit(:name, :description, :price, :address)
  end
end
