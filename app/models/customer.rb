class Customer < ApplicationRecord
  belongs_to :merchant
  has_many   :invoices, dependent: :nullify

  validates :name,  presence: true
  validates :email, presence: true, format: { with: URI::MailTo::EMAIL_REGEXP }
end
