class Review < ApplicationRecord
  belongs_to :monument, required: true, class_name: "Monument", foreign_key: "monument_id", counter_cache: true
  belongs_to :user, required: true, class_name: "User", foreign_key: "user_id", counter_cache: true

  validates :user_id, uniqueness: { scope: :monument_id, message: "may only have one review per monument" }
end
