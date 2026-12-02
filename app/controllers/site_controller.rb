class SiteController < ApplicationController
  def index
    if params[:city1].present? && params[:city2].present?
      slug1 = resolve_city_slug(params[:city1])
      slug2 = resolve_city_slug(params[:city2])
      if slug1 && slug2
        redirect_to versus_path(id: "#{slug1}-versus-#{slug2}")
        return
      end
      flash.now[:alert] = "No se encontró una de las ciudades seleccionadas."
    end

    @cities = City.ordered
    @pedestrian_rank = Dataset.top_by(:pedestrian_share, 5)
    @bike_rank = Dataset.top_by(:bike_share, 5)
    @pt_rank = Dataset.top_by(:public_transport_share, 5)
    @car_rank = Dataset.top_by(:motorized_share, 5)
  end

  def about
  end

  private

  def resolve_city_slug(input)
    normalized = input.to_s.strip.parameterize
    city = City.find_by(permalink: normalized) ||
           City.where("LOWER(name) = ?", input.to_s.strip.downcase).first
    city&.permalink
  end
end
