class AddSpecificDaysToTasks < ActiveRecord::Migration[8.0]
  def change
    add_column :tasks, :specific_days, :integer, array: true, default: []
    add_index :tasks, :specific_days, using: :gin
  end
end
