class UsersController < ApplicationController

  before_action :authenticate_user, only: [:show, :edit, :update]

  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)

    if @user.save
      redirect_to @user, notice: "ユーザーを登録しました"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @user = current_user
    @rooms = current_user.rooms
    @reservations = current_user.reservations.includes(:room)
  end

  def edit
    @user = current_user
  end

  def update
    @user = current_user
    if params[:user][:image]
      image = params[:user][:image]
      image_name = "#{SecureRandom.hex}_#{image.original_filename}"
      File.binwrite(
        Rails.root.join("public/uploads/users/#{image_name}"),
        image.read
      )
      @user.image_name = image_name
    end

    if @user.update(user_params)
      redirect_to user_path(@user), notice: "アカウント情報を更新しました"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def edit_profile
    @user = current_user
  end

  def update_profile
    @user = current_user

    if params[:user][:image]
      image = params[:user][:image]
      image_name = "#{SecureRandom.hex}_#{image.original_filename}"

      File.binwrite(
        Rails.root.join("public/uploads/users/#{image_name}"),
        image.read
      )

      @user.image_name = image_name
    end

    if @user.update(profile_params)
      redirect_to user_path(@user), notice: "プロフィールを更新しました"
    else
      render :edit_profile, status: :unprocessable_entity
    end
  end

  private

  def user_params
    params.require(:user).permit(:name, :email, :password, :password_confirmation, :introduction, :image)
  end

  def profile_params
    params.require(:user).permit(:name, :introduction, :image)
  end
end
