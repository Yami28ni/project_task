class AddDefaultToUserRole < ActiveRecord::Migration[8.1]
  def change
    change_column_default :users, :role,0
    change_column_null :users, :role, false
  end
end
