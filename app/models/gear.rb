class Gear < ApplicationRecord
  has_one_attached :image
  has_many :packing_items, dependent: :destroy
  has_many :packing_lists, through: :packing_items
end
