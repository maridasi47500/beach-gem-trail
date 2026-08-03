class CreateItineraryhasbeaches < ActiveRecord::Migration[8.0]
  def change
    create_table :itineraryhasbeaches do |t|
      t.references :itinerary, null: false, foreign_key: true
      t.references :beach, null: false, foreign_key: true

      t.timestamps
    end
  end
end
