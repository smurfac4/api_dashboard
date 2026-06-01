module Admin
  class IntegrationsController < Admin::BaseController
    before_action :set_integration, only: [:show, :edit, :update, :destroy]

    def index
      @integrations = Integration.all
    end

    def show
    end

    def new
      @integration = Integration.new
    end

    def create
      @integration = Integration.new(integration_params)
      if @integration.save
        redirect_to admin_integration_path(@integration), notice: 'Integration was successfully created.'
      else
        render :new
      end
    end

    def edit
    end

    def update
      if @integration.update(integration_params)
        redirect_to admin_integration_path(@integration), notice: 'Integration was successfully updated.'
      else
        render :edit
      end
    end

    def destroy
      @integration.destroy
      redirect_to admin_integrations_url, notice: 'Integration was successfully destroyed.'
    end

    private

    def set_integration
      @integration = Integration.find(params[:id])
    end

    def integration_params
      params.require(:integration).permit(:name, :integration_type, :configuration, :organization_id)
    end
  end
end
