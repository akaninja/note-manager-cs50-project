require 'spec_helper'
require_relative '../config/router'

describe Router do
  include Rack::Test::Methods
  describe '#call' do
    it 'should route to root with OK status and view' do
      env = Rack::MockRequest.env_for('/', method: 'GET')
      request = Rack::Request.new(env)
      response = Router.new(request).call

      expect(response).to eq [200, {},
        [{ message: 'Bem-vindo ao NoteManager!' }.to_json]]
    end

    it 'should route to root with NOT FOUND status and view' do
      env = Rack::MockRequest.env_for('/bananas', method: 'GET')
      request = Rack::Request.new(env)
      response = Router.new(request).call

      expect(response).to eq [404, {"content-type" => "text/plain"}, [ "Not Found" ]]
    end
  end
end
