module ApplicationHelper
  def page_title
    content_for(:title).presence || "Modal Kombat — Comparador de reparto modal"
  end

  def area_label(area)
    {
      "city" => "Ciudad",
      "inner_city" => "Centro urbano",
      "greater_city" => "Gran ciudad",
      "metropolitan_area" => "Área metropolitana",
      "city_flows" => "Flujos con la ciudad",
      "region" => "Región"
    }.fetch(area.to_s, area.to_s.humanize)
  end

  def scope_label(scope)
    scope == "commuting" ? "Viajes al trabajo" : "Todos los desplazamientos"
  end

  def chart_payload(dataset)
    labels = [ "A pie", "Bicicleta", "Transporte público", "Coche / Moto" ]
    values = [
      dataset.pedestrian_share,
      dataset.bike_share,
      dataset.public_transport_share,
      dataset.motorized_share
    ]
    colors = [ "#10b981", "#3b82f6", "#f59e0b", "#ef4444" ]

    if dataset.other_share > 0
      labels << "Otros"
      values << dataset.other_share
      colors << "#94a3b8"
    end

    JSON.generate(labels: labels, values: values, colors: colors)
  end
end
