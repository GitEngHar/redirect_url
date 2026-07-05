class SafetyRedirectUrlController < ApplicationController
  protect_from_forgery except: [:destroy]
  before_action :set_safety_redirect_url, only: %i[show destroy]
  # 指定したアクションでのみ実行する
  # exceptの場合は指定したアクション以外で実行する before, after, around
  def show
    # viewのレンダリング
    respond_to do |format|
      format.html
      format.json
    end
  end
  def destroy
    @safety_redirect_url.destroy
    respond_to do |format|
      format.html { redirect_to '/redirect_safety_url' }
      format.json { head :no_content }
    end
  end

  private

  def set_safety_redirect_url
    @safety_redirect_url = SafetyRedirectUrl.find(params[:id])
  end

end
