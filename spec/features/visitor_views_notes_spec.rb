require 'spec_helper'

feature "visit notes path" do
  scenario "views notes" do
    first_note = Note.new(title: "Notebook review", description: "Great value.")
    second_note = Note.new(title: "Book review", description: "Horrible!")
    notes = [first_note, second_note]
    allow(Note).to receive(:all).and_return(notes)

    visit '/notes'

    expect(page).to have_content("Notebook review")
    expect(page).to have_content("Great value")
    expect(page).to have_content("Book review")
    expect(page).to have_content("Horrible!")
  end

  scenario "register new note" do
    visit '/notes'
    fill_in 'title', with: 'Groceries list'
    fill_in 'description', with: "- Bananas\n-Apples\nRice"
    click_on 'Submit'
    note = Note.new(title: 'Groceries', description: "- Bananas\n-Apples\nRice", id: 1)
    allow(Note).to receive(:new).and_return(note)
    allow(note).to receive(:save).and_return(note)

    debugger
    expect(current_path).to eq '/notes/1'
    expect(page).to have_content('Groceries')
    expect(page).to have_content("- Bananas\n-Apples\nRice")
  end
end
