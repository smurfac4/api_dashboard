class CreateAuditLogs < ActiveRecord::Migration[8.1]
  def change
    create_table :audit_logs do |t|
      t.integer :action, null: false
      t.references :user, foreign_key: true
      t.references :organization, null: false, foreign_key: true
      t.string :resource_type
      t.bigint :resource_id
      t.jsonb :changes, default: {}

      t.timestamps
    end

    add_index :audit_logs, [:organization_id, :created_at]
    add_index :audit_logs, [:user_id, :action]
  end
end
