class PagesController < ApplicationController
  skip_before_action :authenticate_user!, only: [:home]
  before_action :authenticate_user!

  def home
    redirect_to menu_path if user_signed_in?
  end

  def menu
  end

  def instructions
  end

  def profile
    @levels = Level.order(:level_number)
    @user = current_user
    @total_score = @user.total_high_score
  end

  def update_profile
   if current_user.update(profile_params)
    head :ok
   else
    render json: { errors: current_user.errors.full_messages }, status: :unprocessable_entity
   end
  end

  private

  def profile_params
    params.require(:user).permit(:name, :avatar)
  end
end
