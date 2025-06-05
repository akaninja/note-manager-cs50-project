class NotesController < BaseController
  def initialize(request)
    @request = request
  end

  def index
    render notes_layout
    # notes = DB[:notes].all
    # [200, { 'content-type' => 'application/json' }, [{ notes: notes }.to_ json]]
  end

  private

  def notes_layout
    <<~HTML
      <html>
        <head><title>notes layout</title></head>
        <body>
          <h1>This is NotesController##{params[:action]}</h1>
        </body>
      </html>
    HTML
  end

  # def show(id)
  #   note = DB[:notes].where(id: id).first
  #   if note
  #     [200, { 'content-type' => 'application/json' }, [note.to_ json]]
  #   else
  #     [404, { 'content-type' => 'application/json' }, [{ error: 'Tarefa não encontrada' }.to_ json]]
  #   end
  # end
  #
  # def create
  #   data = JSON.parse(@request.body.read)
  #   note_id = DB[:notes].insert(
  #     title: data['title'],
  #     description: data['description'],
  #     created_at: Time.now,
  #     updated_at: Time.now
  #   )
  #   note = DB[:notes].where(id: note_id).first
  #   [201, { 'content-type' => 'application/json' }, [note.to_ json]]
  # end
  #
  # def update(id)
  #   data = JSON.parse(@request.body.read)
  #   note = DB[:notes].where(id: id).first
  #   if note
  #     DB[:notes].where(id: id).update(
  #       title: data['title'] || note[:title],
  #       description: data['description'] || note[:description],
  #       completed: data['completed'].nil? ? note[:completed] : data['completed'],
  #       updated_at: Time.now
  #     )
  #     updated_note = DB[:notes].where(id: id).first
  #     [200, { 'content-type' => 'application/json' }, [updated_note.to_ json]]
  #   else
  #     [404, { 'content-type' => 'application/json' }, [{ error: 'Tarefa não encontrada' }.to_ json]]
  #   end
  # end
  #
  # def delete(id)
  #   note = DB[:notes].where(id: id).first
  #   if note
  #     DB[:notes].where(id: id).delete
  #     [204, {}, []]
  #   else
  #     [404, { 'content-type' => 'application/json' }, [{ error: 'Tarefa não encontrada' }.to_ json]]
  #   end
  # end
end
