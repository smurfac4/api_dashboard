class CreateIntegrations < ActiveRecord::Migration[8.1]
  def change
    create_table :integrations do |t|
      t.references :organization, null: false, foreign_key: true
      t.string :name, null: false
      t.integer :provider, null: false
      t.string :api_key
      t.string :api_secret
      t.integer :status, default: 1
      t.text :last_error
      t.datetime :last_synced_at

      t.timestamps
    end

    add_index :integrations, [:organization_id, :provider], unique: true
  end
end
