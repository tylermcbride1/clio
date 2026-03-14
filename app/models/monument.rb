class Monument < ApplicationRecord
    has_many  :monuments_to_logs, class_name: "MonumentsLog", foreign_key: "monument_id", dependent: :destroy
    has_many  :reviews, class_name: "Review", foreign_key: "monument_id", dependent: :destroy
end
