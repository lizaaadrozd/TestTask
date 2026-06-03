class CreateCheckInCounters < ActiveRecord::Migration[8.1]
  def change
    create_table :check_in_counters do |t|
      t.string :name
      t.string :code
      t.references :terminal, null: false, foreign_key: true

      t.timestamps
    end
  end
end
