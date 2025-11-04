class AddRolesForUsers < ActiveRecord::Migration[8.0]
  def change
    add_column :users, :role, :string, default: "regular", null: false
  end
end
