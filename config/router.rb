require 'json'

class Router
  def initialize(request)
    @request = request
  end

  def call
    case @request.path
    when "/"
      ok({ message: 'Bem-vindo ao NoteManager!' }.to_json)
    when "/notes"
      ok({notes: [] }.to_json)
    else
      not_found
    end
  end

  private

  def not_found(msg = "Not Found")
    [404, { "content-type" => "text/plain" }, [msg]]
  end

  def ok(body)
    [200, {}, [body]]
  end
end
