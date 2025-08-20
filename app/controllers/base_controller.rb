class BaseController
  require_relative '../helpers/flash_helpers.rb'
  include FlashHelpers
  attr_accessor :request, :session

  def initialize(request)
    @request = request
    @session = request.session
  end

  private

  def user_logged_in?
    !current_user.nil?
  end

  def current_user
    return nil if session['user_id'] == nil or session['user_id'] == 0

    User.find(session['user_id'])
  end

  def template(name = params[:action], controller_name = nil)
    templates_dir = controller_name || self.class.name.downcase.sub("controller", "")
    template_file = File.join(templates_dir, "#{name}.html.erb")

    file_path = File.expand_path(File.join("../../views", template_file), __FILE__)

    if File.exist?(file_path)
      render_erb(file_path)
    else
      "Error: Template file not available: #{template_file}"
    end
  end

  def render_erb(file_path)
    raw = File.read(file_path)
    ERB.new(raw).result(binding)
  end

  def render(body, status: 200)
    [status, { "content-type" => "text/html" }, [body]]
  end

  def render_partial(template_file)
    file_path = File.expand_path(File.join("../../views", template_file), __FILE__)

    if File.exist?(file_path)
      render_erb(file_path)
    else
      "Error: Partial file not available: #{template_file}"
    end
  end

  def redirect_to(uri, template)
    [303, { "location" => uri }, template]
  end

  def params
    request.params
  end

  def symbolize_keys(hash)
    symbolized_hash = {}
    hash.each_pair { |k,v| symbolized_hash[k.to_sym] = v }
    symbolized_hash
  end
end
