class CreateTerminals < ActiveRecord::Migration[8.1]
  def change
    create_table :terminals do |t|
      t.string :name, null: false
      t.string :code, null: false
      t.references :airport, null: false, foreign_key: true, index: true

      t.timestamps
    end

    add_index :terminals, [:airport_id, :code], unique: true
  end
end
