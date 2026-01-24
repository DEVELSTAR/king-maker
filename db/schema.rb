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

ActiveRecord::Schema[8.1].define(version: 2026_01_24_174000) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "app_users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "name"
    t.datetime "remember_created_at"
    t.datetime "reset_password_sent_at"
    t.string "reset_password_token"
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_app_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_app_users_on_reset_password_token", unique: true
  end

  create_table "badges", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "description"
    t.datetime "earned_at"
    t.bigint "goal_id", null: false
    t.string "icon"
    t.string "name"
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["goal_id"], name: "index_badges_on_goal_id"
    t.index ["user_id"], name: "index_badges_on_user_id"
  end

  create_table "daily_activities", force: :cascade do |t|
    t.date "activity_date", null: false
    t.boolean "completed", default: false, null: false
    t.datetime "created_at", null: false
    t.text "notes"
    t.bigint "sankalp_id", null: false
    t.datetime "updated_at", null: false
    t.index ["activity_date"], name: "index_daily_activities_on_activity_date"
    t.index ["sankalp_id", "activity_date"], name: "index_daily_activities_on_sankalp_id_and_activity_date", unique: true
    t.index ["sankalp_id"], name: "index_daily_activities_on_sankalp_id"
  end

  create_table "daily_statuses", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.date "date"
    t.bigint "goal_id", null: false
    t.string "status"
    t.bigint "task_id", null: false
    t.datetime "updated_at", null: false
    t.index ["goal_id"], name: "index_daily_statuses_on_goal_id"
    t.index ["task_id"], name: "index_daily_statuses_on_task_id"
  end

  create_table "goals", force: :cascade do |t|
    t.string "color"
    t.datetime "created_at", null: false
    t.date "end_date"
    t.string "icon"
    t.boolean "is_active"
    t.text "motivation"
    t.date "start_date"
    t.string "title"
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["user_id"], name: "index_goals_on_user_id"
  end

  create_table "not_to_dos", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "description"
    t.bigint "goal_id", null: false
    t.boolean "is_everyday"
    t.string "title"
    t.datetime "updated_at", null: false
    t.index ["goal_id"], name: "index_not_to_dos_on_goal_id"
  end

  create_table "notes", force: :cascade do |t|
    t.text "content"
    t.datetime "created_at", null: false
    t.date "date"
    t.bigint "goal_id", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["goal_id"], name: "index_notes_on_goal_id"
    t.index ["user_id"], name: "index_notes_on_user_id"
  end

  create_table "rewards", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "icon"
    t.text "message"
    t.datetime "read_at"
    t.bigint "sankalp_id"
    t.string "title"
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["sankalp_id"], name: "index_rewards_on_sankalp_id"
    t.index ["user_id"], name: "index_rewards_on_user_id"
  end

  create_table "sankalp_assignments", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "sankalp_id", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["sankalp_id", "user_id"], name: "index_sankalp_assignments_on_sankalp_id_and_user_id", unique: true
    t.index ["sankalp_id"], name: "index_sankalp_assignments_on_sankalp_id"
    t.index ["user_id"], name: "index_sankalp_assignments_on_user_id"
  end

  create_table "sankalp_categories", force: :cascade do |t|
    t.string "color", default: "#6366f1"
    t.datetime "created_at", null: false
    t.text "description"
    t.string "icon", default: "star"
    t.string "name", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id"
    t.index ["name"], name: "index_sankalp_categories_on_name", unique: true
    t.index ["user_id"], name: "index_sankalp_categories_on_user_id"
  end

  create_table "sankalp_users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "first_name", default: "", null: false
    t.string "last_name", default: "", null: false
    t.datetime "remember_created_at"
    t.datetime "reset_password_sent_at"
    t.string "reset_password_token"
    t.integer "role", default: 0, null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_sankalp_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_sankalp_users_on_reset_password_token", unique: true
  end

  create_table "sankalps", force: :cascade do |t|
    t.bigint "category_id", null: false
    t.datetime "created_at", null: false
    t.datetime "deleted_at"
    t.text "description"
    t.date "end_date"
    t.date "start_date", null: false
    t.integer "status", default: 0, null: false
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["category_id"], name: "index_sankalps_on_category_id"
    t.index ["deleted_at"], name: "index_sankalps_on_deleted_at"
    t.index ["status"], name: "index_sankalps_on_status"
    t.index ["user_id"], name: "index_sankalps_on_user_id"
  end

  create_table "streaks", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "current_streak"
    t.bigint "goal_id", null: false
    t.date "last_completed_date"
    t.integer "longest_streak"
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["goal_id"], name: "index_streaks_on_goal_id"
    t.index ["user_id"], name: "index_streaks_on_user_id"
  end

  create_table "sub_tasks", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.boolean "is_completed"
    t.bigint "task_id", null: false
    t.string "title"
    t.datetime "updated_at", null: false
    t.index ["task_id"], name: "index_sub_tasks_on_task_id"
  end

  create_table "tasks", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "description"
    t.string "frequency"
    t.bigint "goal_id", null: false
    t.boolean "is_everyday"
    t.integer "specific_days", default: [], array: true
    t.string "title"
    t.datetime "updated_at", null: false
    t.index ["goal_id"], name: "index_tasks_on_goal_id"
    t.index ["specific_days"], name: "index_tasks_on_specific_days", using: :gin
  end

  add_foreign_key "badges", "app_users", column: "user_id"
  add_foreign_key "badges", "goals"
  add_foreign_key "daily_activities", "sankalps"
  add_foreign_key "daily_statuses", "goals"
  add_foreign_key "daily_statuses", "tasks"
  add_foreign_key "goals", "app_users", column: "user_id"
  add_foreign_key "not_to_dos", "goals"
  add_foreign_key "notes", "app_users", column: "user_id"
  add_foreign_key "notes", "goals"
  add_foreign_key "rewards", "sankalp_users", column: "user_id"
  add_foreign_key "rewards", "sankalps"
  add_foreign_key "sankalp_assignments", "sankalp_users", column: "user_id"
  add_foreign_key "sankalp_assignments", "sankalps"
  add_foreign_key "sankalp_categories", "sankalp_users", column: "user_id"
  add_foreign_key "sankalps", "sankalp_categories", column: "category_id"
  add_foreign_key "sankalps", "sankalp_users", column: "user_id"
  add_foreign_key "streaks", "app_users", column: "user_id"
  add_foreign_key "streaks", "goals"
  add_foreign_key "sub_tasks", "tasks"
  add_foreign_key "tasks", "goals"
end
