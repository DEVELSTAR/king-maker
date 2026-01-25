class AddAdminToAppUsers < ActiveRecord::Migration[8.1]
  def change
    add_column :app_users, :admin, :boolean, default: false
  end
end
