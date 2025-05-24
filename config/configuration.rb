  class Configuration
    attr_accessor :reloading_enabled, :log_level, :database

    def initialize
      @reloading_enabled = false
      @log_level = :info
      @database = "note_manager_database.db"
    end
  end
