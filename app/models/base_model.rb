require 'json'
require 'sqlite3'
require_relative '../../config/database.rb'

class BaseModel
  module ClassMethods
    def save(object)
      serialized_object = object.to_hash
      serialized_object = delete_fields_to_save(serialized_object)
      data = serialized_object.keys.join(", ")
      values = serialized_object.values
      begin
        db.execute("INSERT INTO #{object.class.to_s.downcase + "s"} (#{data}) VALUES (?, ?)", values)
        object.id = db.execute("SELECT last_insert_rowid()")[0][0]
        object
      rescue
        false
      end
    end

    def all
      objects = db.execute("SELECT * FROM #{self.to_s + "s"}")
      objects.map do |object|
        command = headers.flatten.map.with_index { |n,i| [n.to_sym, object[i]] }
        self.new(Hash[*command.flatten])
      end
    end

    def find(id)
      attributes = db.execute("SELECT * FROM #{self.to_s}s WHERE id=#{id}").flatten
      command = headers.flatten.map.with_index { |n,i| [n.to_sym, attributes[i]] }
      self.new(Hash[*command.flatten])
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

    def delete_fields_to_save(serialized_object)
      serialized_object.delete_if { |k, v| k == :id or k == :created_at }
      serialized_object
    end

    def headers
      db.execute ("SELECT name FROM pragma_table_info('#{ self.to_s + "s"}');")
    end
  end

  extend ClassMethods

  def save
    self.class.save(self)
  end
end
