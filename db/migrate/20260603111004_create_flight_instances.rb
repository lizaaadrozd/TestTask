class CreateFlightInstances < ActiveRecord::Migration[8.1]
  def change
    create_table :flight_instances do |t|
      t.references :flight, null: false, foreign_key: true
      t.integer :status
      t.datetime :scheduled_departure_at
      t.datetime :scheduled_arrival_at
      t.datetime :actual_departure_at
      t.datetime :actual_arrival_at

      t.timestamps
    end
  end
end
