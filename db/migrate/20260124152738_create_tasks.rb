class CreateTasks < ActiveRecord::Migration[8.1]
  def change
    create_table :tasks do |t|
      t.references :goal, null: false, foreign_key: true
      t.string :title
      t.text :description
      t.string :frequency
      t.boolean :is_everyday

      t.timestamps
    end
  end
end
