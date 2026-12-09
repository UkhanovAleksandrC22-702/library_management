Rails.application.configure do
  config.enable_reloading = false
  config.eager_load = true
  config.consider_all_requests_local = false
  config.public_file_server.enabled = true
  config.active_record.dump_schema_after_migration = false
  config.log_level = :info
end
