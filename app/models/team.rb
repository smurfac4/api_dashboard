class Team < ApplicationRecord
  belongs_to :organization
  has_many :team_memberships, dependent: :destroy
  has_many :users, through: :team_memberships

  validates :name, presence: true
  validates :organization_id, presence: true

  def add_member(user, role = :member)
    team_memberships.find_or_create_by(user: user) do |tm|
      tm.role = role
    end
  end

  def remove_member(user)
    team_memberships.find_by(user: user)&.destroy
  end
end
