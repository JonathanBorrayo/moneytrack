class ApplicationController < ActionController::Base
  allow_browser versions: :modern
  stale_when_importmap_changes

  around_action :switch_locale
  before_action :authenticate_user!
  before_action :configure_permitted_parameters, if: :devise_controller?

  protected

  def after_sign_in_path_for(_resource)
    root_path
  end

  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(:sign_up, keys: [ :name ])
    devise_parameter_sanitizer.permit(:account_update, keys: [ :name ])
  end

  def switch_locale(&action)
    session[:locale] = params[:locale] if I18n.available_locales.map(&:to_s).include?(params[:locale])
    locale = session[:locale] || http_accept_language || I18n.default_locale
    I18n.with_locale(locale, &action)
  end

  def http_accept_language
    lang = request.env["HTTP_ACCEPT_LANGUAGE"].to_s.scan(/^[a-z]{2}/).first
    lang if I18n.available_locales.map(&:to_s).include?(lang)
  end

  def selected_month
      Date.strptime(params[:month], "%Y-%m")
  rescue TypeError, Date::Error
      Date.current
  end
end
