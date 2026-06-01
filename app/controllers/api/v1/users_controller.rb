module Api
  module V1
    class UsersController < ApplicationController
      skip_before_action :authenticate_user!, only: [:authenticate, :create]
      skip_before_action :authorize_action!, only: [:authenticate, :create]

      def index
        @users = current_user.organization.users.page(params[:page])
        render json: @users, status: :ok
      end

      def show
        @user = User.find(params[:id])
        authorize @user, :show?
        render json: @user, status: :ok
      end

      def create
        @user = User.new(user_params)
        if @user.save
          render json: @user, status: :created
        else
          render_error(@user.errors, :unprocessable_entity)
        end
      end

      def update
        @user = User.find(params[:id])
        authorize @user, :update?
        if @user.update(user_update_params)
          render json: @user, status: :ok
        else
          render_error(@user.errors, :unprocessable_entity)
        end
      end

      def authenticate
        @user = User.find_by(email: params[:email])
        
        if @user&.valid_password?(params[:password])
          token = @user.generate_jwt
          render json: { token: token, user: @user }, status: :ok
        else
          render_unauthorized("Invalid credentials")
        end
      end

      def refresh_token
        token = current_user.generate_jwt
        render json: { token: token }, status: :ok
      end

      private

      def user_params
        params.require(:user).permit(:email, :password, :first_name, :last_name)
      end

      def user_update_params
        params.require(:user).permit(:first_name, :last_name, :role)
      end
    end
  end
end
