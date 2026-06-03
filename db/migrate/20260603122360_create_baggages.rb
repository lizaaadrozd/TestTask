class CreateBaggages < ActiveRecord::Migration[8.1]
  def change
    create_table :baggage do |t|
      t.string :tag_number, null: false
      t.decimal :weight_kg, null: false
      t.references :booking, null: false, foreign_key: true
    
      t.timestamps
    end
    
    add_index :baggage, :tag_number, unique: true
  end
end
