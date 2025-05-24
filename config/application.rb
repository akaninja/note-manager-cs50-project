require 'rack'
require 'json'
require_relative 'router'
require_relative 'configuration'
# Load files for current environment
# require_relative "environments/#{NoteManager::Application.env}"

module NoteManager
  class Application
    class << self
      attr_accessor :config

      def configure
        self.config ||= Configuration.new
        yield(config) if block_given?
      end

      # setup for different environments
      # def env
      #   ENV['RACK_ENV'] || 'development'
      # end
    end

    def initialize
      @app = Rack::Builder.new do
        use Rack::CommonLogger
        use Rack::ContentType, 'application/json'
      end
    end

    def call(env)
      request = Rack::Request.new(env)
      serve_request(request)
    end

    private

    def serve_request(request)
      Router.new(request).route!
    end
  end
end

