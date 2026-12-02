# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[7.2].define(version: 2026_12_02_153000) do
  create_table "cities", force: :cascade do |t|
    t.string "name", null: false
    t.string "country", null: false
    t.string "permalink", null: false
    t.float "lat"
    t.float "lng"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["permalink"], name: "index_cities_on_permalink", unique: true
  end

  create_table "datasets", force: :cascade do |t|
    t.integer "city_id", null: false
    t.integer "year", null: false
    t.string "scope", default: "all_trips", null: false
    t.string "area"
    t.text "notes"
    t.string "source_name"
    t.string "source_url"
    t.integer "population"
    t.float "pedestrian_share", null: false
    t.float "bike_share", null: false
    t.float "public_transport_share", null: false
    t.float "motorized_share", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["city_id", "year"], name: "index_datasets_on_city_id_and_year", unique: true
    t.index ["city_id"], name: "index_datasets_on_city_id"
  end

  add_foreign_key "datasets", "cities"
end
