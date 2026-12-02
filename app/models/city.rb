class City < ApplicationRecord
  has_many :datasets, dependent: :destroy

  before_validation :assign_permalink

  validates :name, :country, :permalink, presence: true
  validates :permalink, uniqueness: true

  scope :ordered, -> { order(:name) }

  def to_param
    permalink
  end

  def latest_dataset
    datasets.order(year: :desc).first
  end

  private

  def assign_permalink
    self.permalink = name.to_s.parameterize if permalink.blank? && name.present?
  end
end
