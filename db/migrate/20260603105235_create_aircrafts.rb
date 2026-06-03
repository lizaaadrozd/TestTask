class CreateAircrafts < ActiveRecord::Migration[8.1]
  def change
    create_table :aircrafts do |t|
      t.string :model
      t.string :registration_number
      t.references :airline, null: false, foreign_key: true

      t.timestamps
    end
  end
end
