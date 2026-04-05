module Api
  module V1
    class AuthController < ApplicationController
      skip_before_action :authenticate!

      def register
        user = User.create!(user_params)
        if user.save
          token = JwtService.encode({ user_id: user.id })
          render json: { token: token, user: format_response(user) }
          else
        render json: { message: "User could not be created", errors: user.errors.full_messages }, status: :unprocessable_entity
        end
      end

      def login
        user = User.find_by(email: params[:email])
        if user&.authenticate(params[:password])
          token = JwtService.encode({ user_id: user.id })
          render json: { token: token, user: format_response(user) }
        else
          render json: { message: "Invalid email or password" }, status: :unauthorized
        end
      end

      def me
        authenticate!
        return unless current_user
        render json: { user: format_response(current_user) }
      end

      private

      def user_params
        params.permit(:username, :email, :password)
      end

      def format_response(user)
        { id: user.id, username: user.username, email: user.email }
      end
    end
  end
end