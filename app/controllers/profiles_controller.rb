class ProfilesController < ApplicationController
  before_action :authenticate_user!
  
  def show
    @user = current_user
  end

  def edit
    @user = current_user
  end

  def update
    @user = current_user
    # Handle both user[email] and direct email params
    user_params_to_use = params[:user].present? ? params.require(:user).permit(:email, :avatar) : params.permit(:email, :avatar)
    if @user.update(user_params_to_use)
      redirect_to profile_path, notice: "Profil mis à jour avec succès."
    else
      render :edit
    end
  end

  private

  def user_params
    params.require(:user).permit(:email, :avatar)
  end
end
