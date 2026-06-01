class TeamMembership < ApplicationRecord
  belongs_to :team
  belongs_to :user

  enum role: { member: 0, moderator: 1, admin: 2 }

  validates :team_id, :user_id, presence: true
  validates :user_id, uniqueness: { scope: :team_id }
end
