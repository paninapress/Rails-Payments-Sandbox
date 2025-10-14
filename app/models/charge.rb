class Charge < ApplicationRecord
  belongs_to :invoice

  enum :status, { authorized: 0, captured: 1, refunded: 2, failed: 3 }, default: :authorized

  validates :amount_cents, numericality: { only_integer: true, greater_than: 0 }

  # Handy guardrails if you want to enforce “charge must match invoice total”
  validate :amount_matches_invoice_total, on: :create

  private

  def amount_matches_invoice_total
    return if invoice.blank?
    if amount_cents != invoice.total_cents
      errors.add(:amount_cents, "must equal the invoice total (#{invoice.total_cents})")
    end
  end
end
