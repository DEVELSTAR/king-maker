class AddThemeToAppUsers < ActiveRecord::Migration[8.1]
  def change
    add_column :app_users, :theme, :string
  end
end
