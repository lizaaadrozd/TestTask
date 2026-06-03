class CreateGates < ActiveRecord::Migration[8.1]
  def change
    create_table :gates do |t|
      t.string :name, null: false
      t.string :code, null: false
      t.references :terminal, null: false, foreign_key: true, index: true

      t.timestamps
    end

    add_index :gates, [:terminal_id, :code], unique: true
  end
end
