class CreateUsersLogs < ActiveRecord::Migration[8.0]
  def change
    create_table :users_logs do |t|
      t.integer :user_id
      t.integer :log_id

      t.timestamps
    end
  end
end
