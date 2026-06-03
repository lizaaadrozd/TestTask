class CreateFlights < ActiveRecord::Migration[8.1]
  def change
    create_table :flights do |t|
      t.string :number
      t.references :airline, null: false, foreign_key: true
      t.references :origin_airport, null: false, foreign_key: true
      t.references :destination_airport, null: false, foreign_key: true

      t.timestamps
    end
  end
end
