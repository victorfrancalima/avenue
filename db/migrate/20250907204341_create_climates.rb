class CreateClimates < ActiveRecord::Migration[7.0]
  def change
    create_table :climates do |t|
      t.string :zip_code
      t.string :city
      t.string :country
      t.float :temp
      t.float :temp_min
      t.float :temp_max
      t.float :humidity
      t.string :pressure
      t.string :float
      t.string :timezone

      t.timestamps
    end
  end
end
