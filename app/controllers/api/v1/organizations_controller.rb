module Api
  module V1
    class OrganizationsController < ApplicationController
      def index
        @organizations = current_user.organization ? [current_user.organization] : []
        render json: @organizations, status: :ok
      end

      def show
        @organization = Organization.find_by!(slug: params[:id])
        authorize @organization, :show?
        render json: @organization, status: :ok
      end

      def create
        @organization = Organization.new(organization_params.merge(owner: current_user))
        authorize @organization, :create?
        
        if @organization.save
          @organization.add_user(current_user, :owner)
          render json: @organization, status: :created
        else
          render_error(@organization.errors, :unprocessable_entity)
        end
      end

      def update
        @organization = Organization.find_by!(slug: params[:id])
        authorize @organization, :update?
        
        if @organization.update(organization_params)
          render json: @organization, status: :ok
        else
          render_error(@organization.errors, :unprocessable_entity)
        end
      end

      def destroy
        @organization = Organization.find_by!(slug: params[:id])
        authorize @organization, :destroy?
        
        @organization.destroy
        head :no_content
      end

      private

      def organization_params
        params.require(:organization).permit(:name, :description, :website)
      end
    end
  end
end
