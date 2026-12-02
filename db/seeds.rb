require "yaml"

curated_path = Rails.root.join("db/data/cities_curated.yml")
entries = YAML.load_file(curated_path)

entries.each do |entry|
  city = City.find_or_initialize_by(permalink: entry.fetch("slug"))
  city.update!(
    name: entry.fetch("name"),
    country: entry.fetch("country")
  )

  shares = entry.fetch("shares")
  dataset = city.datasets.find_or_initialize_by(year: entry.fetch("year"))
  dataset.update!(
    scope: entry.fetch("scope", "all_trips"),
    area: entry["area"],
    notes: entry["notes"],
    source_name: entry["source_name"],
    source_url: entry["source_url"],
    pedestrian_share: shares.fetch("pedestrian"),
    bike_share: shares.fetch("bike"),
    public_transport_share: shares.fetch("public_transport"),
    motorized_share: shares.fetch("motorized")
  )
end

puts "Seeded #{City.count} cities and #{Dataset.count} datasets."
