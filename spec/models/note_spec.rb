require 'spec_helper'
require_relative "../../config/database"

describe 'Note' do
  context '.all' do
    db = NoteManager::Database.connect
    before(:each) do
      db.execute('BEGIN TRANSACTION;')
    end

    after(:each) do
      db.execute('ROLLBACK TRANSACTION;')
    end
    it 'returns all Note objects' do
      Note.new(title: "Notebook review", description: "Great value.").save
      Note.new(title: "Groceries", description: "Onions, lettuce, tomatos").save
      Note.new(title: "Game idea", description: "Capybaras with lazer eyes.").save

      expect(Note.all.size).to eq 3
      expect(Note.all[0].title).to eq "Notebook review"
      expect(Note.all[1].title).to eq "Groceries"
      expect(Note.all[2].title).to eq "Game idea"
    end

    it 'returns empty array when there are no notes' do
      expect(Note.all.size).to eq 0
    end
  end

  xcontext '#save'do
    xit 'saves to database' do
      note = Note.new(title: "Notebook review", description: "Great value.")
      note.save

      expect(note.persisted?).to eq true
    end
  end end
