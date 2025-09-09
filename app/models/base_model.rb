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
        db.execute("INSERT INTO #{class_name_db(object)} (#{data}) VALUES (#{ ('?, ' * values.size).delete_suffix(', ')})", values)
        object.id = db.execute("SELECT last_insert_rowid()")[0][0]
        object
      rescue SQLite3::Exception => e
        puts "SQLite Error: #{e.message}"
        false
      end
    end

    def update(object)
      serialized_object = object.to_hash
      serialized_object = delete_fields_to_save(serialized_object)
      sql_query = "UPDATE #{class_name_db(object)} SET "
      serialized_object.each_pair { |k,v| sql_query << "#{k}='#{v}', " }
      sql_query = sql_query.delete_suffix(", ")
      sql_query << "WHERE id = #{object.id}"
      begin
        db.execute(sql_query)
        object
      rescue SQLite3::Exception => e
        puts "SQLite Error: #{e.message}"
        false
      end
    end

    def delete(id)
      begin
        db.execute("DELETE FROM #{self.to_s + "s"} WHERE id = #{id}")
        true
      rescue SQLite3::Exception => e
        puts "SQLite Error: #{e.message}"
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
      begin
      attributes = db.execute("SELECT * FROM #{self.to_s}s WHERE id=#{id}").flatten
      rescue SQLite3::Exception => e
        puts "SQLite Error: #{e.message}"
        false
      end
      command = headers.flatten.map.with_index { |n,i| [n.to_sym, attributes[i]] }
      return nil if command.flatten.empty?

      self.new(Hash[*command.flatten])
    end

    def find_by(attributes = {})
      where(attributes).first
    end

    def where(attributes = {})
      sql_query = "SELECT * FROM #{self.to_s}s WHERE "
      attributes.each_pair { |k,v| sql_query << "#{k}='#{v}' AND " }
      objects = db.execute(sql_query.delete_suffix("AND "))
      objects.map do |object|
        command = headers.flatten.map.with_index { |n,i| [n.to_sym, object[i]] }
        self.new(Hash[*command.flatten])
      end
    end

    def has_many(table, self_id, self_class)
      objects = db.execute <<~SQL
        SELECT * FROM #{table}
        WHERE #{self_class.downcase}_id = #{self_id};
        SQL
      t_headers = db.execute ("SELECT name FROM pragma_table_info('#{ table }');")
      objects.map do |object|
        command = t_headers.flatten.map.with_index { |n,i| [n.to_sym, object[i]] }
        eval("#{table.delete_suffix('s').capitalize}.new(Hash[*command.flatten])")
      end
    end

    def has_many_through(table, association, self_id, self_class)
      objects = db.execute <<~SQL
        SELECT t.* FROM #{table} t
        JOIN #{association} a ON t.id = a.#{table.delete_suffix('s')}_id
        JOIN #{self_class.downcase << 's'} c ON c.id = a.#{self_class.downcase}_id
        WHERE a.#{self_class.downcase}_id = #{self_id};
        SQL
      t_headers = db.execute ("SELECT name FROM pragma_table_info('#{ table }');")
      objects.map do |object|
        command = t_headers.flatten.map.with_index { |n,i| [n.to_sym, object[i]] }
        eval("#{table.delete_suffix('s').capitalize}.new(Hash[*command.flatten])")
      end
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
      serialized_object.delete_if { |k, v| k == :id or k == :created_at or k == :password}
      serialized_object
    end

    def headers
      db.execute ("SELECT name FROM pragma_table_info('#{ self.to_s + "s"}');")
    end

    def class_name_db(object)
      object.class.to_s.split(/(?=[A-Z])/).join('_').downcase + "s"
    end
  end

  extend ClassMethods

  def save
    self.class.save(self)
  end

  def update(attributes={})
    self.class.update(self)
  end

  def has_many(table, self_id)
    self.class.has_many(table, self_id, self.class.to_s)
  end

  def has_many_through(table, association, self_id)
    self.class.has_many_through(table, association, self_id, self.class.to_s)
  end

  def validate_presence_of(*args)
    args.each do |sym|
      if self.send(sym) == "" or self.send(sym) == nil
        @errors << "#{sym.capitalize} can't be blank"
      end
    end
  end
end
