require_relative "boot"

require "rails"
# Pick the frameworks you want:
require "active_model/railtie"
require "active_job/railtie"
require "active_record/railtie"
require "active_storage/engine"
require "action_controller/railtie"
require "action_mailer/railtie"
require "action_mailbox/engine"
require "action_text/engine"
require "action_view/railtie"
require "action_cable/engine"
# require "rails/test_unit/railtie"

# Require the gems listed in Gemfile, including any gems
# you've limited to :test, :development, or :production.
Bundler.require(*Rails.groups)

# Ensure Devise extends ActiveRecord before any model (e.g. User) is loaded.
# User can be loaded during route drawing (devise_for :users) before the
# :active_record load hook runs; extending here avoids "undefined method 'devise'".
if Gem.loaded_specs.key?("devise")
  require "devise/orm/active_record"
  if defined?(ActiveRecord::Base) && Object.const_defined?("Devise") && Object.const_defined?("Devise::Models")
    ActiveRecord::Base.extend(Devise::Models) unless ActiveRecord::Base.respond_to?(:devise)
  end
end

# #region agent log
begin
  require "fileutils"
  log_path = File.expand_path("../../.cursor/debug-3f0f11.log", __dir__)
  FileUtils.mkdir_p(File.dirname(log_path))
  spec = Gem.loaded_specs["devise"]
  dev_defined = Object.const_defined?("Devise")
  ar_has_devise = defined?(ActiveRecord::Base) && ActiveRecord::Base.respond_to?(:devise)
  File.open(log_path, "a") { |f| f.puts({ sessionId: "3f0f11", hypothesisId: "H1", location: "config/application.rb:after Bundler.require", message: "Boot: Devise loaded and AR has devise?", data: { devise_spec: spec&.version&.to_s, Devise_defined: dev_defined, ActiveRecord_Base_respond_to_devise: ar_has_devise }, timestamp: (Time.now.to_f * 1000).to_i }.to_json) }
rescue => e
  # do not crash if log path missing or unwritable
end
# #endregion

module Rails8Template
  class Application < Rails::Application
    # Initialize configuration defaults for originally generated Rails version.
    config.load_defaults 8.0

    # Please, add to the `ignore` list any other `lib` subdirectories that do
    # not contain `.rb` files, or that should not be reloaded or eager loaded.
    # Common ones are `templates`, `generators`, or `middleware`, for example.
    config.autoload_lib(ignore: %w[assets tasks])

    # Configuration for the application, engines, and railties goes here.
    #
    # These settings can be overridden in specific environments using the files
    # in config/environments, which are processed later.
    #
    # config.time_zone = "Central Time (US & Canada)"
    # config.eager_load_paths << Rails.root.join("extras")
    config.generators do |g|
      g.test_framework nil
      g.factory_bot false
      g.scaffold_stylesheet false
      g.stylesheets false
      g.javascripts false
      g.helper false
      g.system_tests nil
    end
  end
end
