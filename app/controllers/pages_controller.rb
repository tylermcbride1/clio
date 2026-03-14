class PagesController < ApplicationController
  PER_PAGE = 8

  def home
    @city = params[:city].presence
    base = @city.present? ? Monument.where(city: @city) : Monument.all
    @total_count = base.count
    @total_pages = [1, (@total_count.to_f / PER_PAGE).ceil].max
    @page = (params[:page].presence || 1).to_i.clamp(1, @total_pages)
    offset = (@page - 1) * PER_PAGE
    @monuments = base.order(created_at: :desc).offset(offset).limit(PER_PAGE)
    @distances = fetch_distances_from_city_center(@monuments)
  end

  private

  def fetch_distances_from_city_center(monuments)
    key = ENV["GOOGLE_MAPS_API_KEY"]
    return monuments.size.times.map { nil } if key.blank?

    monuments.map do |monument|
      next nil unless monument.latitude.present? && monument.longitude.present?
      center = city_center_for(monument.city)
      next nil unless center
      distance_miles(center[:lat], center[:lng], monument.latitude, monument.longitude, key)
    end
  end

  def city_center_for(city)
    return nil if city.blank?
    { "Chicago" => { lat: 41.8781, lng: -87.6298 } }.fetch(city)
  rescue KeyError
    nil
  end

  def distance_miles(origin_lat, origin_lng, dest_lat, dest_lng, api_key)
    origin = "#{origin_lat},#{origin_lng}"
    dest = "#{dest_lat},#{dest_lng}"
    url = "https://maps.googleapis.com/maps/api/directions/json?origin=#{CGI.escape(origin)}&destination=#{CGI.escape(dest)}&key=#{CGI.escape(api_key)}"
    response = HTTP.get(url)
    return nil unless response.status.success?
    data = JSON.parse(response.body.to_s)
    return nil unless data["routes"].present? && data["routes"][0]["legs"].present?
    meters = data.dig("routes", 0, "legs", 0, "distance", "value")
    return nil unless meters.is_a?(Numeric)
    (meters / 1609.344).round(2).to_s
  rescue StandardError
    nil
  end
end
