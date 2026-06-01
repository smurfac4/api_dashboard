module Api
  module V1
    class ApplicationController < ::ApplicationController
      include Pundit::Authorization
      
      before_action :authenticate_user!, except: [:authenticate]
      before_action :authorize_action!, except: [:authenticate]

      attr_reader :current_user

      rescue_from Pundit::NotAuthorizedError, with: :user_not_authorized
      rescue_from ActiveRecord::RecordNotFound, with: :record_not_found

      protected

      def authenticate_user!
        token = extract_token_from_headers
        return render_unauthorized("No token provided") unless token

        payload = User.decode_jwt(token)
        return render_unauthorized("Invalid token") unless payload

        @current_user = User.find_by(id: payload[0]["user_id"])
        return render_unauthorized("User not found") unless @current_user
      rescue JWT::DecodeError
        render_unauthorized("Invalid token")
      end

      def extract_token_from_headers
        request.headers["Authorization"]&.split(" ")&.last
      end

      def authorize_action!
        authorize self, "#{controller_name}?".to_sym
      rescue Pundit::NotAuthorizedError
        user_not_authorized
      end

      def render_unauthorized(message = "Unauthorized")
        render json: { error: message }, status: :unauthorized
      end

      def render_forbidden(message = "Forbidden")
        render json: { error: message }, status: :forbidden
      end

      def render_not_found(message = "Not found")
        render json: { error: message }, status: :not_found
      end

      def render_error(errors, status = :unprocessable_entity)
        render json: { errors: errors }, status: status
      end

      def user_not_authorized
        render_forbidden("You are not authorized to perform this action")
      end

      def record_not_found
        render_not_found
      end
    end
  end
end
