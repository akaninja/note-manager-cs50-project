require 'sqlite3'

module NoteManager
  class Database
    class << self
      def connect
        case ENV["RACK_ENV"]
        when "development"
          @db ||= SQLite3::Database.open("config/db/note_manager.db")
        when "test"
          @db ||= SQLite3::Database.open("config/db/test_note_manager.db")
        end
        setup_database
        @db
      end

      def setup_database
        # Create table if they dont exist
        @db.execute <<~SQL
        CREATE TABLE IF NOT EXISTS notes (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        user_id INTEGER NOT NULL,
        title VARCHAR(255) NOT NULL,
        description TEXT NOT NULL,
        created_at DATETIME default CURRENT_TIMESTAMP,
        FOREIGN KEY (user_id) REFERENCES users(id)
        );
        SQL
        @db.execute <<~SQL
        CREATE TABLE IF NOT EXISTS users (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        email VARCHAR(255) NOT NULL UNIQUE,
        password_digest VARCHAR(255) NOT NULL,
        created_at DATETIME default CURRENT_TIMESTAMP
        );
        SQL
        @db.execute <<~SQL
        CREATE TABLE IF NOT EXISTS labels (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name VARCHAR(255) NOT NULL UNIQUE,
        created_at DATETIME default CURRENT_TIMESTAMP
        );
        SQL
        @db.execute <<~SQL
        CREATE TABLE IF NOT EXISTS notelabels (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        created_at DATETIME default CURRENT_TIMESTAMP,
        note_id INTEGER NOT NULL,
        label_id INTEGER NOT NULL,
        FOREIGN KEY (note_id) REFERENCES notes(id),
        FOREIGN KEY (label_id) REFERENCES labels(id)
        );
        SQL
      end

      def drop_database
        case ENV["RACK_ENV"]
        when "development"
          File.delete("config/db/note_manager.db") if File.exist?("config/db/note_manager.db")
        when "test"
          File.delete("config/db/test_note_manager.db") if File.exist?("config/db/test_note_manager.db")
        end
      end
    end
  end
end
