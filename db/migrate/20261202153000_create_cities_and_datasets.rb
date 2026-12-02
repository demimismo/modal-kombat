class CreateCitiesAndDatasets < ActiveRecord::Migration[7.2]
  def change
    create_table :cities do |t|
      t.string :name, null: false
      t.string :country, null: false
      t.string :permalink, null: false
      t.float :lat
      t.float :lng

      t.timestamps
    end
    add_index :cities, :permalink, unique: true

    create_table :datasets do |t|
      t.references :city, null: false, foreign_key: true
      t.integer :year, null: false
      t.string :scope, null: false, default: "all_trips"
      t.string :area
      t.text :notes
      t.string :source_name
      t.string :source_url
      t.integer :population
      t.float :pedestrian_share, null: false
      t.float :bike_share, null: false
      t.float :public_transport_share, null: false
      t.float :motorized_share, null: false

      t.timestamps
    end
    add_index :datasets, [ :city_id, :year ], unique: true
  end
end
