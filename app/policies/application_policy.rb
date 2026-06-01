class ApplicationPolicy
  attr_reader :user, :record

  def initialize(user, record)
    @user = user
    @record = record
  end

  def index?
    user&.admin?
  end

  def show?
    user&.admin?
  end

  def create?
    user&.admin? || user&.organization_owner?
  end

  def new?
    create?
  end

  def update?
    user&.admin? || user&.organization_owner?
  end

  def edit?
    update?
  end

  def destroy?
    user&.admin?
  end
end
