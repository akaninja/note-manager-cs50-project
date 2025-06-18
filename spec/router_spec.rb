require 'spec_helper'
require_relative '../config/router'

describe Router do
  include Rack::Test::Methods
  describe '#call' do
    it 'should route to root with OK status and view' do
      env = Rack::MockRequest.env_for('/', method: 'GET')
      request = Rack::Request.new(env)
      response = Router.new(request).call

      expect(response).to include 200
      expect(response).to include ({"content-type" => "text/html"})
    end

    it 'should route to root with NOT FOUND status and view' do
      env = Rack::MockRequest.env_for('/bananas', method: 'GET')
      request = Rack::Request.new(env)
      response = Router.new(request).call

      expect(response).to include 404
      expect(response).to include ({"content-type" => "text/html"})
    end
  end
end
