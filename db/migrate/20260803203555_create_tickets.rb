class CreateTickets < ActiveRecord::Migration[8.0]
  def change
    create_table :tickets do |t|
      t.integer :city_departure_id
      t.integer :city_arrival_id
      t.time :time
      t.date :date

      t.timestamps
    end
  end
end
