# frozen_string_literal: true

require_relative 'boot'

require 'rails/all'
require 'async/cable'

# Require the gems listed in Gemfile, including any gems
# you've limited to :test, :development, or :production.
Bundler.require(*Rails.groups)

module App
  class Application < Rails::Application
    # Initialize configuration defaults for originally generated Rails version.
    config.load_defaults 8.1

    config.active_support.isolation_level = :fiber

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

    # временно отключим генерацию тестов
    config.generators do |g|
      g.test_framework :rspec
    end

    config.i18n.load_path += Dir[Rails.root.join('locales', '*.{rb,yml}')]
    config.i18n.available_locales = %i[ru en]
    config.i18n.default_locale = :ru
    config.active_support.to_time_preserves_timezone = :zone
  end
end
