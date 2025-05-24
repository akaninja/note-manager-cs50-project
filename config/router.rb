class Router
  def initialize(request)
    @request = request
  end

  def route!
    case @request.path
    when "/"
      [200, {}, [{ message: 'Bem-vindo ao NoteManager!' }.to_json]]
    when "/notes"
      [200, {}, [{notes: [] }.to_json]]
    else
      not_found
    end
  end

  private

  def not_found(msg = "Not Found")
    [404, { "content-type" => "text/plain" }, [msg]]
  end
end
