require 'spec_helper'

feature "visit notes path" do

  before(:context) do
    puts "ANTES"
    puts ENV["RACK_ENV"]
  end
 
  scenario "views notes" do
    visit '/notes'

    expect(page).to have_content("Notebook Review")
  end

  after(:context) do
    puts "DEPOIS"
    puts ENV["RACK_ENV"]
  end
end
