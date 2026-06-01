class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  enum :role, { user: 0, admin: 1, organization_owner: 2 }

  belongs_to :organization, optional: true
  has_many :api_keys, dependent: :destroy
  has_many :dashboards, dependent: :destroy
  has_many :audit_logs, dependent: :destroy

  validates :email, presence: true, uniqueness: true
  validates :first_name, :last_name, presence: true

  # JWT Token methods
  def generate_jwt
    JWT.encode({ user_id: id, exp: 24.hours.from_now.to_i }, Rails.application.secrets.secret_key_base)
  end

  def self.decode_jwt(token)
    JWT.decode(token, Rails.application.secrets.secret_key_base)
  rescue JWT::DecodeError
    nil
  end

  def full_name
    "#{first_name} #{last_name}"
  end
end
