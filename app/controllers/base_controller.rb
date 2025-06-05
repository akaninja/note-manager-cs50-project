class BaseController
  attr_reader :request

  def initialize(request)
    @request = request
  end

  def index
    render template
  end

  private

  def template(name = params[:action])
    templates_dir = self.class.name.downcase.sub("controller", "")
    template_file = File.join(templates_dir, "#{name}.html.erb")

    file_path = File.expand_path(File.join("../../views", template_file), __FILE__)

    if File.exist?(file_path)
      render_erb(file_path)
    else
      "Error: Template file not available: #{template_file}"
    end
  end

  def render_erb(file_path)
    File.read(file_path)
  end

  def render(body, status: 200)
    [status, { "content-type" => "text/html" }, [body]]
  end

  def redirect_to(uri)
    [302, { "Location" => uri }, []]
  end

  def params
    request.params
  end
end
