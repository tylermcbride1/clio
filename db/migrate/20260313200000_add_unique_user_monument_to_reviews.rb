# One review per user per monument: remove duplicates (keep latest), then add unique index.
class AddUniqueUserMonumentToReviews < ActiveRecord::Migration[8.0]
  def up
    # Keep only the most recent review per (user_id, monument_id); delete the rest
    execute(<<-SQL.squish)
      DELETE FROM reviews
      WHERE id NOT IN (
        SELECT MAX(id) FROM reviews GROUP BY user_id, monument_id
      )
    SQL
    add_index :reviews, [:user_id, :monument_id], unique: true, name: "index_reviews_on_user_id_and_monument_id"
  end

  def down
    remove_index :reviews, name: "index_reviews_on_user_id_and_monument_id"
  end
end
