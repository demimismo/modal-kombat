class Dataset < ApplicationRecord
  belongs_to :city

  validates :year, :scope, :pedestrian_share, :bike_share, :public_transport_share, :motorized_share, presence: true

  scope :latest_per_city, -> {
    where(id: select("MAX(id)").group(:city_id))
  }

  def self.top_by(column, limit = 10)
    allowed = %w[pedestrian_share bike_share public_transport_share motorized_share]
    raise ArgumentError, "Invalid ranking column: #{column}" unless allowed.include?(column.to_s)

    latest_per_city.includes(:city).order(column => :desc).limit(limit)
  end

  def other_share
    rest = (100.0 - (pedestrian_share + bike_share + public_transport_share + motorized_share)).round(1)
    rest > 0.2 ? rest : 0.0
  end

  def sustainable_share
    (pedestrian_share + bike_share + public_transport_share).round(1)
  end
end
