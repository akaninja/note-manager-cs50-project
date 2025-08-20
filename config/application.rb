require 'rack'
require 'json'
require_relative 'router'
# Load files for current environment
# require_relative "environments/#{NoteManager::Application.env}"

module NoteManager
  class Application
    def call(env)
      env['rack.session'] = {} if env['rack.session'] == nil
      env['rack.session']['user_id'] = 0 if env['rack.session']['user_id'] == nil
      env['rack.session']['flash'] = {} if env['rack.session']['flash'] == nil
      request = Rack::Request.new(env)
      serve_request(request)
    end

    private

    def serve_request(request)
      Router.new(request).call
    end
  end
end

