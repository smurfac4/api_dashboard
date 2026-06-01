require "devise"
require "devise/orm/active_record"

Devise.setup do |config|
  # The secret key used by Devise. Devise uses this key to generate
  # random tokens. Please ensure you keep it secret in production.
  config.secret_key = Rails.application.secret_key_base if Rails.application.respond_to?(:secret_key_base)

  # Configure the e-mail address which will be shown in Devise::Mailer.
  config.mailer_sender = "please-change-me@example.com"

  # If using this application as API-only, do not use navigational formats
  # for HTML redirects. Keep it empty if you only use JSON endpoints.
  config.navigational_formats = []

  # Add any other Devise configuration below as needed.
end
