connection = ActiveRecord::Base.connection
raise "Ожидается PostgreSQL" unless connection.adapter_name == "PostgreSQL"
expected = "library_management_#{Rails.env}"
raise "Неверная база" unless connection.current_database == expected
puts "База: #{connection.current_database}"
puts connection.select_value("SELECT version()")
