class HomeController < BaseController
  def index
    if user_logged_in?
      redirect_to('http://localhost:3000/notes', template(:index))
    else
      render template
    end
  end
end
