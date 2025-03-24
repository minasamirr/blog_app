class ApplicationController < ActionController::API
  before_action :authenticate_request

  attr_reader :current_user

  private

  # Encode a payload with an expiration (default: 24 hours)
  def jwt_encode(payload, exp = 24.hours.from_now)
    payload[:exp] = exp.to_i
    JWT.encode(payload, Rails.application.secret_key_base)
  end

  # Decode the token and return a HashWithIndifferentAccess
  def jwt_decode(token)
    decoded = JWT.decode(token, Rails.application.secret_key_base)[0]
    HashWithIndifferentAccess.new(decoded)
  rescue
    nil
  end

  # Extract the token from the Authorization header and verify it
  def authenticate_request
    header = request.headers["Authorization"]
    header = header.split(" ").last if header
    decoded = jwt_decode(header)
    if decoded && decoded[:user_id]
      @current_user = User.find_by(id: decoded[:user_id])
    end
    render json: { error: "Not Authorized" }, status: :unauthorized unless @current_user
  end
end
