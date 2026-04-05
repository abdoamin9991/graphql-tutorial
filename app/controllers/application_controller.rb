class ApplicationController < ActionController::API
  before_action :authenticate!

  def current_user
    @current_user ||= begin
                        token = request.headers["Authorization"]&.split(" ")&.last
                        decoded = JwtService.decode(token) if token
                        User.find(decoded[:user_id]) if decoded
                      end
    @current_user
  end

  def authenticate!
    render json: { error: "Not authenticated" }, status: :unauthorized unless current_user
  end
end
