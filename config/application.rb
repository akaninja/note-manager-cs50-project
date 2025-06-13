require 'rack'
require 'json'
require_relative 'router'
# Load files for current environment
# require_relative "environments/#{NoteManager::Application.env}"

module NoteManager
  class Application
    def call(env)
      request = Rack::Request.new(env)
      serve_request(request)
    end

    private

    def serve_request(request)
      Router.new(request).call
    end
  end
end

