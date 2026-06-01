class Dashboard < ApplicationRecord
  belongs_to :user
  belongs_to :organization
  has_many :widgets, dependent: :destroy

  validates :title, presence: true
  validates :user_id, :organization_id, presence: true
  validates :slug, uniqueness: { scope: :organization_id }

  before_create :generate_slug

  enum layout: { grid_2: 0, grid_3: 1, grid_4: 2, single: 3 }

  def generate_slug
    self.slug = title.downcase.gsub(/[^a-z0-9]+/, '-').gsub(/^-|-$/, '')
  end

  def add_widget(title, widget_type, config = {})
    widgets.create(
      title: title,
      widget_type: widget_type,
      config: config,
      position: widgets.count
    )
  end
end
