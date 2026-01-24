class CreateStreaks < ActiveRecord::Migration[8.1]
  def change
    create_table :streaks do |t|
      t.references :user, null: false, foreign_key: { to_table: :app_users }
      t.references :goal, null: false, foreign_key: true
      t.integer :current_streak
      t.integer :longest_streak
      t.date :last_completed_date

      t.timestamps
    end
  end
end
