require_relative '../../config/database.rb'

ENV["RACK_ENV"] = "test"

begin
  db = NoteManager::Database.connect
rescue SQLite3::Exception => e
  puts e
ensure
  db.close if db
end

ENV["RACK_ENV"] = "development"
