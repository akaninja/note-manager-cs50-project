require_relative '../../config/database.rb'

ENV["RACK_ENV"] = "development"

begin
  db = NoteManager::Database.connect
rescue SQLite3::Exception => e
  puts e
ensure
  db.close if db
end
