require 'rubygems'
require 'bundler/setup'
Bundler.require(:default, ENV['RACK_ENV'] || 'development')

# Load environment variables from .env file
# require 'dotenv'
# Dotenv.load

# Load the application configuration file
require_relative 'config/application'

# Use rack middleware to reload application when files change
use Rack::Reloader, 0

# Initialize the application
run NoteManager::Application.new
