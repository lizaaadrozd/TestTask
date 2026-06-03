class CreateAircrafts < ActiveRecord::Migration[8.1]
  def change
    create_table :aircrafts do |t|
      t.string :model, null: false
      t.string :registration_number, null: false
      t.references :airline, null: false, foreign_key: true

      t.timestamps
    end

    add_index :aircrafts, :registration_number, unique: true
    add_index :aircrafts, :airline_id
  end
end
