class CreateMonumentsLogs < ActiveRecord::Migration[8.0]
  def change
    create_table :monuments_logs do |t|
      t.integer :monument_id
      t.integer :log_id

      t.timestamps
    end
  end
end
