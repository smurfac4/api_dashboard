class CreateOrganizations < ActiveRecord::Migration[8.1]
  def change
    create_table :organizations do |t|
      t.string :name, null: false
      t.string :slug, null: false
      t.text :description
      t.string :website
      t.references :owner, foreign_key: { to_table: :users }

      t.timestamps
    end

    add_index :organizations, :slug, unique: true
    add_index :organizations, :name, unique: true
  end
end
