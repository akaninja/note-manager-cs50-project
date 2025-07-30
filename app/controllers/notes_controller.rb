class NotesController < BaseController
  def initialize(request)
    @request = request
  end

  def index
    note = Note.new(title: "Review", description: "Good", id: 1)
    @notes = [note]
    # @notes = Note.all
    @note = Note.new
    render template
  end

  def show
    @note = Note.find(params[:id])
  end

  def create
    @note = Note.new(note_params)
    if @note.save
      render template(:show)
    else
      # @notes = Note.all
      @notes = []
      render template(:index)
    end
  end

  private
 
  def note_params
    s_params = symbolize_keys(params)
    { title: s_params[:title], description: s_params[:description] }
  end

  def symbolize_keys(hash)
    symbolized_hash = {}
    hash.each_pair { |k,v| symbolized_hash[k.to_sym] = v }
    symbolized_hash
  end
end
