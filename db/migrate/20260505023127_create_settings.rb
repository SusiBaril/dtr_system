class CreateSettings < ActiveRecord::Migration[8.1]
  def change
    create_table :settings do |t|
      t.float :target_hours

      t.timestamps
    end
  end
end
