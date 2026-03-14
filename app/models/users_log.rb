class UsersLog < ApplicationRecord
    belongs_to :user, required: true, class_name: "User", foreign_key: "user_id"
    belongs_to :log, required: true, class_name: "Log", foreign_key: "log_id"
end
