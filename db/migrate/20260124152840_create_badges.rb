class CreateBadges < ActiveRecord::Migration[8.1]
  def change
    create_table :badges do |t|
      t.references :user, null: false, foreign_key: { to_table: :app_users }
      t.references :goal, null: false, foreign_key: true
      t.string :name
      t.string :description
      t.string :icon
      t.datetime :earned_at

      t.timestamps
    end
  end
end
