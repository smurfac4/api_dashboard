class AuditLog < ApplicationRecord
  belongs_to :user, optional: true
  belongs_to :organization

  enum action_type: { create: 0, update: 1, delete: 2, view: 3, authenticate: 4, authorize: 5 }

  validates :action_type, :organization_id, presence: true

  scope :recent, -> { order(created_at: :desc) }
  scope :by_user, ->(user) { where(user: user) }
  scope :by_action_type, ->(action_type) { where(action_type: action_type) }

  def self.log_action(action_type, user, organization, resource = nil, changes = nil)
    create(
      action_type: action_type,
      user: user,
      organization: organization,
      resource_type: resource&.class&.name,
      resource_id: resource&.id,
      changes: changes
    )
  end
end
