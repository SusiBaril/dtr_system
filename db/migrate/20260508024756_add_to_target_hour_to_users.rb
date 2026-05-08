class AddToTargetHourToUsers < ActiveRecord::Migration[8.1]
  def change
    add_column :users, :target_hour, :float
  end
end
