class NotesController < BaseController
  def initialize(request)
    @request = request
  end

  def index
    @notes = []
    render template
  end
end
