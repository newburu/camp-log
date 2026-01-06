class CreateGears < ActiveRecord::Migration[8.1]
  def change
    create_table :gears do |t|
      t.string :name
      t.string :brand
      t.integer :weight
      t.text :memo

      t.timestamps
    end
  end
end
