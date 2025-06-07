class NotesController < BaseController
  def initialize(request)
    @request = request
  end

  def index
    note_one = Note.new(title: "Notebook Review", description: "Great notebook, 10/10")
    note_two = Note.new(title: "Groceries", description: "Lemons, rice, beans, chicken")
    note_three = Note.new(title: "Trip plan", description: "Lets go to the beach")
    @notes = [note_one, note_two, note_three]
    render template
  end
end
