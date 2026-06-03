class CreateCheckInAssignments < ActiveRecord::Migration[8.1]
  def change
    create_table :check_in_assignments do |t|
      t.references :flight_instance, null: false, foreign_key: true
      t.references :check_in_counter, null: false, foreign_key: true
      t.datetime :active_from
      t.datetime :active_to

      t.timestamps
    end
  end
end
