class Merchant < ApplicationRecord
  has_many :customers, dependent: :destroy
  has_many :invoices,  dependent: :destroy

  validates :name,  presence: true
  validates :email, presence: true, format: { with: URI::MailTo::EMAIL_REGEXP }
end
