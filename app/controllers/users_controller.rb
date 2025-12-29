class UsersController < ApplicationController
  def create
    @user=User.new(user_params)

    if @user.save
      UserMailer.welcome_email(@user).deliver_now
      redirect_to @user
    else
      render :new
    end
  end

  def new
    @user=User.new
  end

  def index
    @users=User.all
  end

  def show
  end
end
