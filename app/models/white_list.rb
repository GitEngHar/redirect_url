class WhiteList < ApplicationRecord
  scope :allow, -> { where(enabled: true) }
  scope :allow_https_subdomain, ->(subdomain) { where(schema: "https").where("domain like ?", "#{subdomain}%") }

  validates :schema, presence: true
  validates :schema, inclusion: { in: %w[https http] }
  # !がついているとValidationされる (saveが伴う create / update / save)
end
