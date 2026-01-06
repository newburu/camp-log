json.extract! gear, :id, :name, :brand, :weight, :memo, :image, :created_at, :updated_at
json.url gear_url(gear, format: :json)
json.image url_for(gear.image)
