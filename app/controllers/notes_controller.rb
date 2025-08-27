class NotesController < BaseController
  def index
    if user_logged_in?
      @notes = Note.where(user_id: current_user.id)
      @note = Note.new
      render template
    else
      set_flash('alert', "Not authorized.")

      redirect_to("http://localhost:3000", template(:index, "base"))
    end
  end

  def show
    if user_logged_in? && authorized?
      @note = Note.find(params[:id])
      render template
    else
      set_flash('alert', "Not authorized.")

      redirect_to("http://localhost:3000/notes", template(:index, "base"))
    end
  end

  def edit
    if user_logged_in? && authorized?
      @note = Note.find(params[:id])
      render template
    else
      set_flash('alert', "Not authorized.")

      redirect_to("http://localhost:3000/notes", template(:index, "base"))
    end
  end

  def update
    if user_logged_in? && authorized?
      @note = Note.find(params[:id])
      if @note.update(title: note_params[:title], description: note_params[:description])
        set_flash('notice', "Update successfull")

        render template(:show)
      else
        render template(:edit)
      end
    else
      set_flash('alert', "Not authorized.")

      redirect_to("http://localhost:3000/notes", template(:index, "base"))
    end
  end

  def create
    if user_logged_in?
      @note = Note.new(note_params.merge(user_id: current_user.id))
      if @note.save
        set_flash("notice", "Note created successfully.")
        redirect_to("http://localhost:3000/notes/#{@note.id.to_s}", template(:show, "base"))
      else
        @notes = Note.where(user_id: current_user.id)
        render template(:index)
      end
    else
      set_flash('alert', "Not authorized.")

      redirect_to("http://localhost:3000/notes", template(:index, "base"))
    end
  end

  def delete
    if user_logged_in? && authorized?
      note = Note.delete(params[:id])
      set_flash("notice", "Note deleted successfully.") if note

      @note = Note.new
      @notes = Note.where(user_id: current_user.id)
      render template(:index)
    end
  end

  private
 
  def note_params
    s_params = symbolize_keys(params)
    { title: s_params[:title], description: s_params[:description] }
  end

  def authorized?
    Note.find(params[:id]).user_id == current_user.id
  end
end
