require_relative '../../config/database.rb'

ENV["RACK_ENV"] = "test"

begin
  db = NoteManager::Database.drop_database
rescue SQLite3::Exception => e
  puts e
end

ENV["RACK_ENV"] = "development"

