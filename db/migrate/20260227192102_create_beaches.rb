class CreateBeaches < ActiveRecord::Migration[8.0]
  def change
    create_table :beaches do |t|
      t.string :name
      t.string :lat
      t.string :lon
      t.string :lieu
      t.string :pic

      t.timestamps
    end
  end
end
