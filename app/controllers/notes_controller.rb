class NotesController < BaseController
  def initialize(request)
    @request = request
  end

  def index
    @note = { title: 'This is the note title', description: 'a full Note Description' }
    render template
  end
end
