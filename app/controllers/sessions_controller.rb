class SessionsController < ApplicationController
  def new
  end

  def create
    user = User.find_by(email: params[:session][:email])
    # puts "#{params[:session][:email]} and #{params[:session][:password]}"
    if user&.authenticate(params[:session][:password])
      session[:user_id] = user.id
      head :ok
    else
      head :unauthorized
    end
  end
  def destroy
    session[:user_id] = nil
    redirect_to root_path, notice: "Logged out"
  end
end
