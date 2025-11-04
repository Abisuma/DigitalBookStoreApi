class ApplicationController < ActionController::API
  rescue_from ActiveRecord::RecordNotFound, with: :record_not_found

  private

  def record_not_found(exception)
    # You can log the exception if you want
    # Rails.logger.warn(exception.message)

    render json: { error: "Record not found" }, status: :not_found
  end

  private

    def authorize_request
      header = request.headers["Authorization"]
      header = header.split(" ").last if header.present?

      begin
        secret_key = Rails.application.credentials.secret_key_base || ENV["SECRET_KEY_BASE"]
        decoded = JWT.decode(header, secret_key, true, algorithm: "HS256")[0]

        if BlacklistedToken.exists?(jti: decoded["jti"])
          render json: { errors: "Token has been revoked" }, status: :unauthorized
        else
          @current_user = User.find(decoded["user_id"])
        end
      rescue ActiveRecord::RecordNotFound, JWT::DecodeError
        render json: { errors: "Unauthorized" }, status: :unauthorized
      end
  end
end
