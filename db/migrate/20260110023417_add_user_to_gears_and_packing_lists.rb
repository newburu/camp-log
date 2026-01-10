class AddUserToGearsAndPackingLists < ActiveRecord::Migration[8.1]
  def change
    add_reference :gears, :user, null: true, foreign_key: true
    add_reference :packing_lists, :user, null: true, foreign_key: true
  end
end
