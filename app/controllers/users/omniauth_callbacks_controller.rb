class Users::OmniauthCallbacksController < Devise::OmniauthCallbacksController
  # See https://github.com/heartcombo/devise/wiki/OmniAuth:-Overview

  def google_oauth2
    # You need to implement the method below in your model (e.g. app/models/user.rb)
    @user = User.from_omniauth(request.env["omniauth.auth"])

    if @user.persisted?
      sign_in_and_redirect @user, event: :authentication
      set_flash_message(:notice, :success, kind: "Google") if is_navigational_format?
    else
      session["devise.google_data"] = request.env["omniauth.auth"].except(:extra)
      Rails.logger.error "Google OAuth Failed: #{@user.errors.full_messages.join(', ')}"
      redirect_to new_user_session_path, alert: "Authentication failed."
    end
  end

  def twitter2
    # You need to implement the method below in your model (e.g. app/models/user.rb)
    @user = User.from_omniauth(request.env["omniauth.auth"])

    if @user.persisted?
      sign_in_and_redirect @user, event: :authentication
      set_flash_message(:notice, :success, kind: "X (Twitter)") if is_navigational_format?
    else
      session["devise.twitter2_data"] = request.env["omniauth.auth"].except("extra")
      Rails.logger.error "Twitter OAuth Failed: #{@user.errors.full_messages.join(', ')}"
      redirect_to new_user_session_path, alert: "Authentication failed."
    end
  end

  def failure
    failure_message = "OmniAuth Failure: strategy=#{request.env['omniauth.strategy'].inspect}, error=#{request.env['omniauth.error'].inspect}, error_type=#{request.env['omniauth.error.type'].inspect}, params=#{params.inspect}"
    Rails.logger.error failure_message
    redirect_to root_path, alert: "Login failed: #{request.env['omniauth.error.type']}"
  end
end
