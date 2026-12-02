class CitiesController < ApplicationController
  def index
    @cities = City.ordered.includes(:datasets)
    @pedestrian_rank = Dataset.top_by(:pedestrian_share, 20)
    @bike_rank = Dataset.top_by(:bike_share, 20)
    @pt_rank = Dataset.top_by(:public_transport_share, 20)
    @car_rank = Dataset.top_by(:motorized_share, 20)

    respond_to do |format|
      format.html
      format.json { render json: @cities.as_json(only: [ :name, :permalink, :country ]) }
    end
  end

  def show
    @city = City.find_by!(permalink: params[:id])
    @dataset = @city.latest_dataset
    @other_cities = City.where.not(id: @city.id).ordered
  end

  def versus
    slug1, slug2 = params[:id].to_s.split("-versus-", 2)
    @city1 = City.find_by!(permalink: slug1)
    @city2 = City.find_by!(permalink: slug2)
    @dataset1 = @city1.latest_dataset
    @dataset2 = @city2.latest_dataset
    @cities = City.ordered
  end
end
