class CreateSubTasks < ActiveRecord::Migration[8.1]
  def change
    create_table :sub_tasks do |t|
      t.references :task, null: false, foreign_key: true
      t.string :title
      t.boolean :is_completed
      t.boolean :is_everyday, default: true
      t.date :specific_dates, array: true, default: []
      t.integer :specific_days, array: true, default: []
      t.index :specific_days, using: :gin

      t.timestamps
    end
  end
end
