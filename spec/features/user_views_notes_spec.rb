require 'spec_helper'

# Feature tests pending adjustments.
# Sessions not working properlly in rspec tests.

xfeature "User views notes" do
  scenario "successfully" do
    user = User.new(email: "user@email.com", password: "123456", id: 1)
    first_note = Note.new(title: "Notebook review", description: "Great value.")
    second_note = Note.new(title: "Book review", description: "Horrible!")
    notes = [first_note, second_note]
    allow(User).to receive(:authenticate)
      .with("user@email", "123456")
      .and_return(user)
    allow(Note).to receive(:all).and_return(notes)

    visit '/notes'

    expect(current_path).to eq "/"
    expect(page).not_to have_content("Notebook review")
    expect(page).not_to have_content("Great value")
    expect(page).not_to have_content("Book review")
    expect(page).not_to have_content("Horrible!")
  end

  scenario "must be logged in" do
    user = User.new(email: "user@email.com", password: "123456", id: 1)
    first_note = Note.new(title: "Notebook review", description: "Great value.")
    second_note = Note.new(title: "Book review", description: "Horrible!")
    notes = [first_note, second_note]
    allow(Note).to receive(:all).and_return(notes)

    visit '/notes'

    expect(current_path).to eq "/"
    expect(page).not_to have_content("Notebook review")
  end

  scenario 'login', type: :feature do
    user = User.new(email: "user@email.com", password: "123456", id: 1)
    allow(User).to receive(:authenticate)
      .with("user@email.com", "123456")
      .and_return(user)
    allow(Note).to receive(:all).and_return([])
    allow(User).to receive(:find).with(user.id).and_return(user)

    visit "/"

    fill_in "email", with: user.email
    fill_in "password", with: user.password
    click_on "Login"

    expect(current_path).to eq "/notes"
    expect(page).to have_content "Logged in successfully"
  end
end
