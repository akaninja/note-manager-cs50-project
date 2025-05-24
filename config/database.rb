require 'sqlite3'
module NoteManager
  class Database
    class << self
      def connect
        @db ||= SQLite3::Database.open(NoteManager::Application.config.database)
        # setup_database
        @db
      end

      def setup_database
        # Cria tabelas se não existirem
        # @db.create_table? :tasks do
        #   primary_key :id
        #   String :title, null: false
        #   String :description, text: true
        #   TrueClass :completed, default: false
        #   DateTime :created_at
        #   DateTime :updated_at
        # end
      end
    end
  end
end
