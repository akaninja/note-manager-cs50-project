require 'json'
require 'sqlite3'

class BaseModel
  module ClassMethods

    def save(object)
      serialized_object = object.to_hash
      serialized_object.delete(:id)
      data = serialized_object.keys.join(", ")
      values = serialized_object.values
      db.execute("INSERT INTO #{object.class.to_s.downcase + "s"} (#{data}) VALUES (?, ?, ?, ?)", values)
      db.close
    end

    def all
      objects = db.execute("SELECT * FROM #{self.class}")
      db.close
      objects.map { |o| new(JSON.parse(o)) }
    end

    private

    def db
      case ENV["RACK_ENV"]
      when "development"
        @db ||= SQLite3::Database.open("config/db/note_manager.db")
      when "test"
        @db ||= SQLite3::Database.open("config/db/test_note_manager.db")
      end
      @db
    end
  end

  extend ClassMethods

  def save
    self.class.save(self)
  end
 
  private

  def ensure_presence_of_id
    self.id ||= self.class.next_available_id
  end
end
