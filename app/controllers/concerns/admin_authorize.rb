module AdminAuthorize
  extend ActiveSupport::Concern

  private
  def authorize_admin
    render json: { error: "Forbidden" }, status: :forbidden unless @current_user&.admin?
  end
end
