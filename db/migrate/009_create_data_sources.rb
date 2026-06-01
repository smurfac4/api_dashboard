class CreateDataSources < ActiveRecord::Migration[8.1]
  def change
    create_table :data_sources do |t|
      t.references :integration, null: false, foreign_key: true
      t.references :organization, null: false, foreign_key: true
      t.string :name, null: false
      t.integer :source_type, default: 0
      t.jsonb :config, default: {}
      t.integer :status, default: 0
      t.text :last_error
      t.datetime :last_fetched_at

      t.timestamps
    end
  end
end
