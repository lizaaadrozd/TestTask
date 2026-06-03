class CreateBaggages < ActiveRecord::Migration[8.1]
  def change
    create_table :baggages do |t|
      t.string :tag_number
      t.decimal :weight_kg
      t.references :booking, null: false, foreign_key: true

      t.timestamps
    end
  end
end
