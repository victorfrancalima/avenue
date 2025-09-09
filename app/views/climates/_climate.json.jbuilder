json.extract! climate, :id, :zip_code, :city, :country, :temp, :temp_min, :temp_max, :humidity, :pressure, :float, :timezone, :created_at, :updated_at
json.url climate_url(climate, format: :json)
