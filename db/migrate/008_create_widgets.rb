class CreateWidgets < ActiveRecord::Migration[8.1]
  def change
    create_table :widgets do |t|
      t.references :dashboard, null: false, foreign_key: true
      t.string :title, null: false
      t.integer :widget_type, null: false
      t.integer :position
      t.jsonb :config, default: {}

      t.timestamps
    end
  end
end
