class ChangeRoleDefaultOnUsers < ActiveRecord::Migration[8.1]
  def change
    change_column_default :users, :role, from: nil, to: 0
    User.where(role: nil).update_all(role: 0)
  end
end
