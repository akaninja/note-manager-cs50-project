class NotesController < BaseController
  def index
    if user_logged_in?
      @notes = Note.all
      @note = Note.new
      render template
    else
      set_flash('alert', "Not authorized.")

      redirect_to("http://localhost:3000", template(:index, "base"))
    end
  end

  def show
    if user_logged_in?
      @note = Note.find(params[:id])
      render template
    else
      set_flash('alert', "Not authorized.")

      redirect_to("http://localhost:3000", template(:index, "base"))
    end
  end

  def create
    @note = Note.new(note_params)
    if @note.save
      redirect_to("http://localhost:3000/notes/#{@note.id.to_s}", template(:show))
    else
      @notes = Note.all
      render template(:index)
    end
  end

  private
 
  def note_params
    s_params = symbolize_keys(params)
    { title: s_params[:title], description: s_params[:description] }
  end
end
