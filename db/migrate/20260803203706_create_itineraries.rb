class CreateItineraries < ActiveRecord::Migration[8.0]
  def change
    create_table :itineraries do |t|
      t.string :city_departure_id
      t.string :city_arrival_id
      t.string :name

      t.timestamps
    end
  end
end
