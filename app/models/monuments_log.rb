class MonumentsLog < ApplicationRecord
    belongs_to :monument, required: true, class_name: "Monument", foreign_key: "monument_id", counter_cache: :monuments_to_logs_count
    belongs_to :log, required: true, class_name: "Log", foreign_key: "log_id"
end
