# bu sınıf veri tabanı ile konuşan sınıfımız. business logic tutan yer burasıdır.

class Feedback < ApplicationRecord
  # applicationRecord'tan miras aldığı için migration ile yazdığımız veri nesnesinin tüm kolonlarını bilir.
  validates :customer_name, presence: true # uygulama seviyesinde null kontrolü
  validates :email, format: { with: URI::MailTo::EMAIL_REGEXP }, allow_blank: true
  validates :channel, presence: true, inclusion: { in: %w[web mobile email sms] }
  validates :rating, presence: true, numericality: { only_integer: true, greater_than_or_equal_to: 1, less_than_or_equal_to: 5 }
  validates :comment, presence: true, length: { minimum: 10 }
  validates :status, inclusion: { in: %w[new reviewed archived] }
end
