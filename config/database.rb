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
        id INT PRIMARY KEY,
        title VARCHAR(255) NOT NULL,
        description TEXT NOT NULL,
        created_at DATETIME NOT NULL,
        updated_at DATETIME NOT NULL
        );
        SQL
      end

      def reset_database
        # TODO
      end
    end
  end
end
