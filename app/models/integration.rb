class Integration < ApplicationRecord
  belongs_to :organization
  has_many :data_sources, dependent: :destroy

  # ИСПРАВЛЕНО: Новый синтаксис enum для Rails 8
  enum :status, { active: 0, inactive: 1, error: 2 }
  enum :provider, { github: 0, stripe: 1, slack: 2, google_analytics: 3, zendesk: 4, custom_api: 5 }

  validates :name, presence: true
  validates :organization_id, presence: true
  validates :provider, presence: true
  validates :api_key, presence: true, if: -> { provider.present? }

  # Если используешь gem 'attr_encrypted', убедиться, что ключи настроены.
  # Если он будет ругаться, можно временно закомментировать эти две строки:
  attr_encrypted :api_key
  attr_encrypted :api_secret

  def test_connection
    case provider&.to_sym # Добавил безопасный вызов &, если провайдер nil
    when :github
      test_github_connection
    when :stripe
      test_stripe_connection
    when :slack
      test_slack_connection
    else
      { success: false, message: "Provider not implemented" }
    end
  rescue StandardError => e
    update(status: :error, last_error: e.message)
    { success: false, message: e.message }
  end

  private

  def test_github_connection
    response = HTTParty.get(
      "https://api.github.com/user",
      headers: { "Authorization" => "Bearer #{api_key}", "User-Agent" => "Rails-App" } # GitHub требует User-Agent
    )
    if response.success?
      update(status: :active, last_error: nil)
      { success: true, message: "Connected to GitHub" }
    else
      update(status: :error, last_error: response.parsed_response.to_s)
      { success: false, message: "Failed to connect" }
    end
  end

  def test_stripe_connection
    { success: true, message: "Stripe connection test" }
  end

  def test_slack_connection
    { success: true, message: "Slack connection test" }
  end
end