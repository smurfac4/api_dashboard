class Widget < ApplicationRecord
  belongs_to :dashboard

  validates :title, :widget_type, presence: true
  validates :dashboard_id, presence: true

  enum widget_type: { metric: 0, chart: 1, table: 2, list: 3, custom: 4 }

  store :config, accessors: [:data_source, :metric_type, :refresh_interval]
end
