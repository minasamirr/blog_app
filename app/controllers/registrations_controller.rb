class RegistrationsController < ActionController::API
  # Completely disable CSRF protection
  skip_forgery_protection
  
  def create
    @user = User.new(registration_params)
    if @user.save
      # Instead of using session, return a token (or user data) directly
      token = jwt_encode(user_id: @user.id)
      render json: { message: "Signed up successfully!", user: @user, token: token }, status: :created
    else
      render json: { errors: @user.errors.full_messages }, status: :unprocessable_entity
    end
  end
  
  private
  
  def registration_params
    params.require(:user).permit(:name, :email, :password, :image)
  end
  
  def jwt_encode(payload, exp = 24.hours.from_now)
    payload[:exp] = exp.to_i
    JWT.encode(payload, Rails.application.secret_key_base)
  end
end
