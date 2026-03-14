class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
  has_many  :users_to_logs, class_name: "UsersLog", foreign_key: "user_id", dependent: :destroy
  has_many  :logs, through: :users_to_logs, source: :log
  has_many  :reviews, class_name: "Review", foreign_key: "user_id", dependent: :destroy
end
