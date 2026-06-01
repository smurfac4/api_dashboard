class ApiKey < ApplicationRecord
  belongs_to :user

  validates :user_id, presence: true
  validates :name, presence: true, uniqueness: { scope: :user_id }

  before_create :generate_token

  def generate_token
    self.token = SecureRandom.hex(32)
  end

  def active?
    expires_at.blank? || expires_at > Time.current
  end

  def regenerate_token!
    update(token: SecureRandom.hex(32))
    token
  end
end
