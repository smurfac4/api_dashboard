# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 11) do
  create_table "api_keys", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "expires_at"
    t.datetime "last_used_at"
    t.string "name", null: false
    t.string "token", null: false
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["token"], name: "index_api_keys_on_token", unique: true
    t.index ["user_id", "name"], name: "index_api_keys_on_user_id_and_name", unique: true
    t.index ["user_id"], name: "index_api_keys_on_user_id"
  end

  create_table "audit_logs", force: :cascade do |t|
    t.integer "action", null: false
    t.json "changes", default: {}
    t.datetime "created_at", null: false
    t.integer "organization_id", null: false
    t.bigint "resource_id"
    t.string "resource_type"
    t.datetime "updated_at", null: false
    t.integer "user_id"
    t.index ["organization_id", "created_at"], name: "index_audit_logs_on_organization_id_and_created_at"
    t.index ["organization_id"], name: "index_audit_logs_on_organization_id"
    t.index ["user_id", "action"], name: "index_audit_logs_on_user_id_and_action"
    t.index ["user_id"], name: "index_audit_logs_on_user_id"
  end

  create_table "dashboards", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "description"
    t.boolean "is_public", default: false
    t.integer "layout", default: 0
    t.integer "organization_id", null: false
    t.string "slug", null: false
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["organization_id", "slug"], name: "index_dashboards_on_organization_id_and_slug", unique: true
    t.index ["organization_id"], name: "index_dashboards_on_organization_id"
    t.index ["user_id"], name: "index_dashboards_on_user_id"
  end

  create_table "data_sources", force: :cascade do |t|
    t.json "config", default: {}
    t.datetime "created_at", null: false
    t.integer "integration_id", null: false
    t.text "last_error"
    t.datetime "last_fetched_at"
    t.string "name", null: false
    t.integer "organization_id", null: false
    t.integer "source_type", default: 0
    t.integer "status", default: 0
    t.datetime "updated_at", null: false
    t.index ["integration_id"], name: "index_data_sources_on_integration_id"
    t.index ["organization_id"], name: "index_data_sources_on_organization_id"
  end

  create_table "integrations", force: :cascade do |t|
    t.string "api_key"
    t.string "api_secret"
    t.datetime "created_at", null: false
    t.text "last_error"
    t.datetime "last_synced_at"
    t.string "name", null: false
    t.integer "organization_id", null: false
    t.integer "provider", null: false
    t.integer "status", default: 1
    t.datetime "updated_at", null: false
    t.index ["organization_id", "provider"], name: "index_integrations_on_organization_id_and_provider", unique: true
    t.index ["organization_id"], name: "index_integrations_on_organization_id"
  end

  create_table "organizations", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "description"
    t.string "name", null: false
    t.integer "owner_id"
    t.string "slug", null: false
    t.datetime "updated_at", null: false
    t.string "website"
    t.index ["name"], name: "index_organizations_on_name", unique: true
    t.index ["owner_id"], name: "index_organizations_on_owner_id"
    t.index ["slug"], name: "index_organizations_on_slug", unique: true
  end

  create_table "reports", force: :cascade do |t|
    t.json "config", default: {}
    t.datetime "created_at", null: false
    t.integer "created_by_id"
    t.json "data", default: {}
    t.text "error_message"
    t.datetime "generated_at"
    t.integer "organization_id", null: false
    t.integer "report_type", default: 0
    t.integer "status", default: 0
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.index ["created_by_id"], name: "index_reports_on_created_by_id"
    t.index ["organization_id"], name: "index_reports_on_organization_id"
  end

  create_table "team_memberships", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "role", default: 0
    t.integer "team_id", null: false
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["team_id", "user_id"], name: "index_team_memberships_on_team_id_and_user_id", unique: true
    t.index ["team_id"], name: "index_team_memberships_on_team_id"
    t.index ["user_id"], name: "index_team_memberships_on_user_id"
  end

  create_table "teams", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "description"
    t.string "name", null: false
    t.integer "organization_id", null: false
    t.datetime "updated_at", null: false
    t.index ["organization_id", "name"], name: "index_teams_on_organization_id_and_name", unique: true
    t.index ["organization_id"], name: "index_teams_on_organization_id"
  end

  create_table "users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email", null: false
    t.string "encrypted_password", null: false
    t.string "first_name", null: false
    t.string "last_name", null: false
    t.integer "organization_id"
    t.datetime "remember_created_at"
    t.datetime "reset_password_sent_at"
    t.string "reset_password_token"
    t.integer "role", default: 0
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["organization_id"], name: "index_users_on_organization_id"
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  create_table "widgets", force: :cascade do |t|
    t.json "config", default: {}
    t.datetime "created_at", null: false
    t.integer "dashboard_id", null: false
    t.integer "position"
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.integer "widget_type", null: false
    t.index ["dashboard_id"], name: "index_widgets_on_dashboard_id"
  end

  add_foreign_key "api_keys", "users"
  add_foreign_key "audit_logs", "organizations"
  add_foreign_key "audit_logs", "users"
  add_foreign_key "dashboards", "organizations"
  add_foreign_key "dashboards", "users"
  add_foreign_key "data_sources", "integrations"
  add_foreign_key "data_sources", "organizations"
  add_foreign_key "integrations", "organizations"
  add_foreign_key "organizations", "users", column: "owner_id"
  add_foreign_key "reports", "organizations"
  add_foreign_key "reports", "users", column: "created_by_id"
  add_foreign_key "team_memberships", "teams"
  add_foreign_key "team_memberships", "users"
  add_foreign_key "teams", "organizations"
  add_foreign_key "users", "organizations"
  add_foreign_key "widgets", "dashboards"
end
