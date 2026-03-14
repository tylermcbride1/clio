class CreateMonuments < ActiveRecord::Migration[8.0]
  def change
    create_table :monuments do |t|
      t.integer :location_id
      t.text :description
      t.string :image
      t.string :name
      t.date :date_of_significance
      t.string :wikipedia_link
      t.string :address_1
      t.string :address_2
      t.string :city
      t.string :state
      t.string :country
      t.integer :zip
      t.float :latitude
      t.float :longitude
      t.integer :monuments_to_logs_count
      t.integer :reviews_count

      t.timestamps
    end
  end
end
