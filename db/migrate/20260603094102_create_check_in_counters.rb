class CreateCheckInCounters < ActiveRecord::Migration[8.1]
  def change
    create_table :check_in_counters do |t|
      t.string :name, null: false
      t.string :code, null: false
      t.references :terminal, null: false, foreign_key: true, index: true

      t.timestamps
    end

    add_index :check_in_counters, [:terminal_id, :code], unique: true
  end
end
