class CreateReviews < ActiveRecord::Migration[8.0]
  def change
    create_table :reviews do |t|
      t.string :title
      t.float :rating
      t.text :description
      t.integer :user_id
      t.integer :monument_id

      t.timestamps
    end
  end
end
