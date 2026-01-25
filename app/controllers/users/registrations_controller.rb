class Users::RegistrationsController < Devise::RegistrationsController
  before_action :configure_sign_up_params, only: [ :create ]
  before_action :configure_account_update_params, only: [ :update ]

  protected

  def update_resource(resource, params)
    if params[:password].present? || params[:email].present?
      resource.update_with_password(params)
    else
      resource.update_without_password(params)
    end
  end

  def configure_sign_up_params
    devise_parameter_sanitizer.permit(:sign_up, keys: [ :name ])
  end

  def configure_account_update_params
    devise_parameter_sanitizer.permit(:account_update, keys: [ :name, :theme, :custom_yellow, :custom_white, :custom_black ])
  end
end
