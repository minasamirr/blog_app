class AuthenticationController < ApplicationController
  skip_before_action :authenticate_request, only: [ :signup, :login ]

  # POST /signup
  def signup
    user = User.new(signup_params)
    if user.save
      token = jwt_encode(user_id: user.id)
      render json: { token: token, user: user }, status: :created
    else
      render json: { errors: user.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # POST /login
  def login
    user = User.find_by(email: params[:email])
    if user && user.authenticate(params[:password])
      token = jwt_encode(user_id: user.id)
      render json: { token: token, user: user }, status: :ok
    else
      render json: { error: "Invalid email or password" }, status: :unauthorized
    end
  end

  # DELETE /logout
  def logout
    render json: { message: "Logged out successfully. Please discard your token." }, status: :ok
  end

  private

  def signup_params
    params.permit(:name, :email, :password, :image)
  end

  def jwt_encode(payload, exp = 24.hours.from_now)
    payload[:exp] = exp.to_i
    JWT.encode(payload, Rails.application.secret_key_base)
  end
end
