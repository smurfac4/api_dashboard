module Admin
  class AuditLogsController < Admin::BaseController
    def index
      @audit_logs = AuditLog.all
    end

    def show
      @audit_log = AuditLog.find(params[:id])
    end
  end
end
