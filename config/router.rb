require 'json'
Dir[File.join(__dir__, "..", "app", "controllers", "*.rb")].each {|file| require file }
Dir[File.join(__dir__, "..", "app", "models", "*.rb")].each {|file| require file }

class Router
  def initialize(request)
    @request = request
    @sections ||= path_sections
  end

  def call
    if klass = controller_class
      add_params_to_request

      controller = klass.new(@request)
      action = route_params[:action]

      if controller.respond_to?(action)
        return controller.public_send(action)
      end
    end

    not_found
  end

  private

  def add_params_to_request
    @request.params.merge!(route_params)
  end

  def not_found(msg = "Not Found")
    [404, { "content-type" => "text/html" }, [msg]]
  end

  def route_params
    @route_info ||= begin
      resource = path_sections[0] || "home"
      id, action = find_id_and_action(path_sections[1])
      { resource: resource, action: action, id: id }
    end
  end

  def find_id_and_action(section)
    if @request.get?
      n_action = path_sections[2]
      if n_action.nil?
        if section.nil?
          [nil, :index]
        else
          [section, :show]
        end
      else
        [section, n_action]
      end
    else
      n_action = path_sections[2]
      if @request.params['_method'] == "delete"
        [section, :delete]
      elsif n_action.nil?
        [section, :create]
      else
        [section, n_action]
      end
    end
  end

  def path_sections
    @request.path.split("/").reject { |s| s.empty? }
  end

  def controller_name
    "#{route_params[:resource].capitalize}Controller"
  end

  def controller_class
    Object.const_get(controller_name)
  rescue NameError
    nil
  end
end
