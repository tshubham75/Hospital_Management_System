class UserMailer < ApplicationMailer
  def send_login_details(user, password)
    @user = user
    @password = password
    mail(to: @user.email, subject: "Your Login Details")
  end
end
