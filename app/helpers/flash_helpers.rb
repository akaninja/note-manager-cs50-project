module FlashHelpers
  def set_flash(type, message)
    session['flash'][type] = message
  end

  def get_flash(type)
    if session['flash'] and session['flash'][type]
      message = session['flash'][type]
      session['flash'].delete(type)
      return message
    end
  end
end
