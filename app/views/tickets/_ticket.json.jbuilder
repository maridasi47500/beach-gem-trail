json.extract! ticket, :id, :city_departure_id, :city_arrival_id, :time, :date, :created_at, :updated_at
json.url ticket_url(ticket, format: :json)
