# config/initializers/action_cable.rb

Rails.application.config.after_initialize do
  if Rails.env.production?
    ActionCable.server.config.cable = Rails.application.config_for(:cable)

    ActionCable.server.config.allowed_request_origins = [
      ENV.fetch('DOMAIN') { 'http://localhost:3000' }
    ]
  end

  if Rails.env.development?
    ActionCable.server.config.logger = Logger.new(STDOUT)
  end
end
