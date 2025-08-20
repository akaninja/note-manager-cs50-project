require 'spec_helper'

# Feature tests pending adjustments.
# Sessions not working properlly in rspec tests.
xfeature "User register note", type: :feature do
  scenario "successfully" do
    user = User.new(email: "user@email.com", password: "123456", id: 1)
    note = Note.new(title: 'Groceries list', description: "Bananas, Apples, Rice", id: 1)
    allow(Note).to receive(:new).and_call_original
    allow(Note).to receive(:all).and_return([note])
    allow(Note).to receive(:new).with({title: note.title, description: note.description}).and_return(note)
    allow(Note).to receive(:find).with('1').and_return(note)
    allow(note).to receive(:save).and_return(note)
    allow(User).to receive(:find).and_return(user)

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
    user = User.new(email: "user@email.com", password: "123456", id: 1)
    allow(Note).to receive(:new).and_call_original
    allow(Note).to receive(:all).and_return([])
    allow(Note).to receive(:new).with({title: "", description: ""}).and_call_original
    allow_any_instance_of(Note).to receive(:save).and_call_original
    allow(User).to receive(:find).and_return(user)

    visit '/notes'
    fill_in 'title', with: ''
    fill_in 'description', with: ''
    click_on 'Submit'

    expect(Note).to have_received(:new).with({title: "", description: ""}).once
    expect(current_path).to eq "/notes"
    expect(page).to have_content("Title can't be blank")
    expect(page).to have_content("Description can't be blank")
  end

  scenario "must be logged in" do
    allow(User).to receive(:find).and_return(false)
    visit '/notes'

    expect(current_path).to eq "/"
  end
end
