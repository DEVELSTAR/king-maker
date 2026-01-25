class CreateGoals < ActiveRecord::Migration[8.1]
  def change
    create_table :goals do |t|
      t.references :user, null: false, foreign_key: { to_table: :app_users }
      t.string :title
      t.text :motivation
      t.date :start_date
      t.date :end_date
      t.string :icon
      t.string :color
      t.boolean :is_active, default: true

      t.timestamps
    end
  end
end
