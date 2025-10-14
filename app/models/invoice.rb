class Invoice < ApplicationRecord
  belongs_to :merchant
  belongs_to :customer

  has_many :line_items, dependent: :destroy
  has_one  :charge,     dependent: :destroy

  # Keep totals accurate any time we save (e.g., after adding/removing line items)
  before_save :compute_totals

  validates :subtotal_cents, :tax_cents, :total_cents,
            numericality: { only_integer: true, greater_than_or_equal_to: 0 }, allow_nil: true

  def compute_totals
    self.subtotal_cents = line_items.sum { _1.quantity * _1.unit_price_cents }
    self.tax_cents      = (subtotal_cents * 0.085).to_i # demo: 8.5% tax
    self.total_cents    = subtotal_cents + tax_cents
  end

  def unpaid?
    status.blank? || status == "unpaid"
  end
end
