class CreateDashboards < ActiveRecord::Migration[8.1]
  def change
    create_table :dashboards do |t|
      t.references :user, null: false, foreign_key: true
      t.references :organization, null: false, foreign_key: true
      t.string :title, null: false
      t.string :slug, null: false
      t.text :description
      t.integer :layout, default: 0
      t.boolean :is_public, default: false

      t.timestamps
    end

    add_index :dashboards, [:organization_id, :slug], unique: true
  end
end
