class CreatePackingItems < ActiveRecord::Migration[8.1]
  def change
    create_table :packing_items do |t|
      t.references :packing_list, null: false, foreign_key: true
      t.references :gear, null: false, foreign_key: true

      t.timestamps
    end
  end
end
