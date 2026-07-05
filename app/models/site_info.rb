class SiteInfo < ApplicationRecord
  # has_many :safety_redirect_urls
  # 学習用に作成しただけ
  # before_validationを書けばvalidationの前に文字列置換とかできる
  validate do |site_info|
    unless site_info.index_url.include?('https://') || site_info.index_url.include?('http://')
      site_info.errors[:index_url] << 'is not a valid URL'
    end
  end
  after_destroy do
    Rails.logger.info "SiteInfo is deleted: #{attributes}"
  end
end
