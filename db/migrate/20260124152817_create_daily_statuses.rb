class CreateDailyStatuses < ActiveRecord::Migration[8.1]
  def change
    create_table :daily_statuses do |t|
      t.references :goal, null: false, foreign_key: true
      t.references :task, null: false, foreign_key: true
      t.string :status
      t.date :date

      t.timestamps
    end
  end
end
