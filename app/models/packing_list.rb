class PackingList < ApplicationRecord
  belongs_to :user, optional: true
  has_many :packing_items, dependent: :destroy
  has_many :gears, through: :packing_items
end
