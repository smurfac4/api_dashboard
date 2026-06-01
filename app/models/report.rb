class Report < ApplicationRecord
  belongs_to :organization
  belongs_to :created_by, class_name: "User", foreign_key: :created_by_id

  validates :title, presence: true
  validates :organization_id, :created_by_id, presence: true

  enum report_type: { summary: 0, detailed: 1, custom: 2 }
  enum status: { pending: 0, processing: 1, completed: 2, failed: 3 }

  store :config
  store :data

  def generate!
    update(status: :processing)
    begin
      self.data = generate_report_data
      update(status: :completed, generated_at: Time.current)
    rescue StandardError => e
      update(status: :failed, error_message: e.message)
    end
  end

  private

  def generate_report_data
    {
      generated_at: Time.current,
      period: config["period"],
      metrics: {}
    }
  end
end
