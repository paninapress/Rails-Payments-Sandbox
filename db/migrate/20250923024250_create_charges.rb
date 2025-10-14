class CreateCharges < ActiveRecord::Migration[8.0]
  def change
    create_table :charges do |t|
      t.references :invoice, null: false, foreign_key: true
      t.integer :amount_cents
      t.integer :status
      t.string :auth_code
      t.string :processor_ref

      t.timestamps
    end
  end
end
