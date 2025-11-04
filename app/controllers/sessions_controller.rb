class SessionsController < ApplicationController
  before_action :authorize_request, only: [ :logout ]
    def create
      user = User.find_by(email: params[:email])
      if user&.authenticate(params[:password])
        token = encode_token({ user_id: user.id })
        render json: { token: token, user: user }, status: :ok
      else
        render json: { error: "Invalid email or password" }, status: :unauthorized
      end
    end


  def logout
    header = request.headers["Authorization"]
  token = header.split(" ").last if header.present?

  secret_key = Rails.application.credentials.secret_key_base || ENV["SECRET_KEY_BASE"]
  decoded = JWT.decode(token, secret_key, true, algorithm: "HS256")[0]

  BlacklistedToken.create!(jti: decoded["jti"], exp: Time.at(decoded["exp"]))
    render json: { message: "Logged out successfully." }, status: :ok
  end

  private

  def encode_token(payload)
    payload[:jti] = SecureRandom.uuid
    payload[:exp] = 24.hours.from_now.to_i
    JWT.encode(payload, secret_key = Rails.application.credentials.secret_key_base || ENV["SECRET_KEY_BASE"])
  end
end
