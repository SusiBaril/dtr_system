class EnforceUserPresenceOnAttendancesAndTasks < ActiveRecord::Migration[8.1]
  def change
    change_column_null :attendances, :user_id, false
    change_column_null :tasks, :user_id, false
  end
end
