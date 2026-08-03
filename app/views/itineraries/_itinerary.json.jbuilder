json.extract! itinerary, :id, :city_departure_id, :city_arrival_id, :name, :created_at, :updated_at
json.url itinerary_url(itinerary, format: :json)
