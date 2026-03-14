class Log < ApplicationRecord
  has_many  :users_to_logs, class_name: "UsersLog", foreign_key: "log_id", dependent: :destroy
  has_many  :monuments_to_logs, class_name: "MonumentsLog", foreign_key: "log_id", dependent: :destroy
  has_many  :monuments, through: :monuments_to_logs, source: :monument
end
