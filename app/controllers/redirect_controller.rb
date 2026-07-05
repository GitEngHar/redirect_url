class RedirectController < ApplicationController
  before_action :set_safety_redirect_url, only: %i[show destroy]
  def show
    redirect_to @redirect_domain.domain
  end
  private
  def set_safety_redirect_url
    @redirect_domain = SafetyRedirectUrl.select(:domain).find_by(target_id: redirect_param[:key])
  end

  def redirect_param
    params.permit(
      :key
    )
  end

end
