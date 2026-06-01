class CreateReports < ActiveRecord::Migration[8.1]
  def change
    create_table :reports do |t|
      t.references :organization, null: false, foreign_key: true
      t.references :created_by, foreign_key: { to_table: :users }
      t.string :title, null: false
      t.integer :report_type, default: 0
      t.integer :status, default: 0
      t.jsonb :config, default: {}
      t.jsonb :data, default: {}
      t.datetime :generated_at
      t.text :error_message

      t.timestamps
    end
  end
end
