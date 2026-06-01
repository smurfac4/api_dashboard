class AuditLog < ApplicationRecord
  belongs_to :user, optional: true
  belongs_to :organization

  enum action: { create: 0, update: 1, delete: 2, view: 3, authenticate: 4, authorize: 5 }

  validates :action, :organization_id, presence: true

  scope :recent, -> { order(created_at: :desc) }
  scope :by_user, ->(user) { where(user: user) }
  scope :by_action, ->(action) { where(action: action) }

  def self.log_action(action, user, organization, resource = nil, changes = nil)
    create(
      action: action,
      user: user,
      organization: organization,
      resource_type: resource&.class&.name,
      resource_id: resource&.id,
      changes: changes
    )
  end
end
