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

  context "register notes" do
    scenario "successfully" do
      note = Note.new(title: 'Groceries list', description: "Bananas, Apples, Rice", id: 1)
      allow(Note).to receive(:new).and_call_original
      allow(Note).to receive(:all).and_return([note])
      allow(Note).to receive(:new).with({title: note.title, description: note.description}).and_return(note)
      allow(Note).to receive(:find).with('1').and_return(note)
      allow(note).to receive(:save).and_return(note)

      visit '/notes'
      fill_in 'title', with: note.title
      fill_in 'description', with: note.description
      click_on 'Submit'

      expect(Note).to have_received(:new).with({title: note.title, description: note.description}).once
      expect(Note).to have_received(:find).with('1')
      expect(current_path).to eq "/notes/1"
      expect(page).to have_content(note.title)
      expect(page).to have_content(note.description)
    end

    scenario "must fill all fields" do
      allow(Note).to receive(:new).and_call_original
      allow(Note).to receive(:all).and_return([])
      allow(Note).to receive(:new).with({title: "", description: ""}).and_call_original
      allow_any_instance_of(Note).to receive(:save).and_call_original

      visit '/notes'
      fill_in 'title', with: ''
      fill_in 'description', with: ''
      click_on 'Submit'

      expect(Note).to have_received(:new).with({title: "", description: ""}).once
      expect(current_path).to eq "/notes"
      expect(page).to have_content("Title can't be blank")
      expect(page).to have_content("Description can't be blank")
    end
  end
end
