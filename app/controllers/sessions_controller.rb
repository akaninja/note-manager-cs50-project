require 'bcrypt'

class SessionsController < BaseController
  def create
    @user = User.authenticate(user_params[:email], user_params[:password])

    if @user
      session['user_id'] = @user.id
      set_flash('notice', "Logged in successfully")

      return redirect_to("http://localhost:3000/notes", template(:index))
    else
      set_flash('alert', "Check your e-mail and password and try again.")

      return redirect_to("http://localhost:3000", template(:index))
    end
  end

  def destroy
    session['user_id'] = nil
    set_flash('alert', "You have logged out successfully.")

    return redirect_to("http://localhost:3000", template(:index))
  end

  private
 
  def user_params
    s_params = symbolize_keys(params)
    { email: s_params[:email], password: s_params[:password]}
  end
end
