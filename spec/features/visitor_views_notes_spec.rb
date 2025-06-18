require 'spec_helper'

feature "visit notes path" do
  scenario "views notes" do
    visit '/notes'

    expect(page).to have_content("Notebook Review")
  end
end
