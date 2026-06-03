class CreateBookings < ActiveRecord::Migration[8.1]
  def change
    create_table :bookings do |t|
      t.string :pnr
      t.references :passenger, null: false, foreign_key: true

      t.timestamps
    end
  end
end
