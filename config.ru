require 'rubygems'
require 'bundler/setup'
require 'rack/session'
require 'rack/session/cookie'
# Load the application configuration file
require_relative 'config/application'
Bundler.require(:default, ENV['RACK_ENV'] || 'development')

# Load environment variables from .env file
require 'dotenv'
Dotenv.load

use Rack::Session::Cookie, # :domain => "localhost",
                           # :path => "/",
                           :httponly => true,
                           :secret => ENV["SECRET_KEY"],
                           :expire_after => 3600 # Session expiration in seconds


# Use rack middleware to reload application when files change
use Rack::Reloader, 0

run NoteManager::Application.new
