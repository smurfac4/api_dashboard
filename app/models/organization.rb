class Organization < ApplicationRecord
  belongs_to :owner, class_name: "User", foreign_key: :owner_id
  has_many :users, dependent: :destroy
  has_many :teams, dependent: :destroy
  has_many :dashboards, dependent: :destroy
  has_many :integrations, dependent: :destroy
  has_many :audit_logs, dependent: :destroy

  validates :name, presence: true, uniqueness: true
  validates :slug, presence: true, uniqueness: true
  validates :owner_id, presence: true

  before_create :generate_slug

  def generate_slug
    self.slug = name.downcase.gsub(/[^a-z0-9]+/, '-').gsub(/^-|-$/, '')
  end

  def add_user(user, role = :member)
    user.update(organization_id: id)
    teams.find_or_create_by(name: "Default").add_member(user, role)
  end
end
