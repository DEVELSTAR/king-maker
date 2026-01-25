class CreateNotToDos < ActiveRecord::Migration[8.1]
  def change
    create_table :not_to_dos do |t|
      t.references :goal, null: false, foreign_key: true
      t.string :title
      t.text :description
      t.boolean :is_everyday
      t.date :specific_dates, array: true, default: []
      t.integer :specific_days, array: true, default: []
      t.index :specific_days, using: :gin
      t.timestamps
    end
  end
end
