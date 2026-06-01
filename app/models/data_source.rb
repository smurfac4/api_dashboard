class DataSource < ApplicationRecord
  belongs_to :integration
  belongs_to :organization

  validates :name, presence: true
  validates :integration_id, :organization_id, presence: true

  enum source_type: { api: 0, database: 1, csv: 2, webhook: 3 }

  store :config

  def fetch_data
    case source_type.to_sym
    when :api
      fetch_from_api
    when :database
      fetch_from_database
    else
      { error: "Source type not implemented" }
    end
  end

  private

  def fetch_from_api
    response = HTTParty.get(config["url"], headers: config["headers"])
    if response.success?
      update(last_fetched_at: Time.current, status: :active)
      response.parsed_response
    else
      update(status: :error, last_error: response.message)
      nil
    end
  end

  def fetch_from_database
    # Database connection logic
    {}
  end
end
