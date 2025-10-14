class CreateInvoices < ActiveRecord::Migration[8.0]
  def change
    create_table :invoices do |t|
      t.references :merchant, null: false, foreign_key: true
      t.references :customer, null: false, foreign_key: true
      t.integer :subtotal_cents
      t.integer :tax_cents
      t.integer :total_cents
      t.string :status

      t.timestamps
    end
  end
end
