class LogsController < ApplicationController
  before_action :authenticate_user!, only: [:index, :new, :show, :edit, :create, :destroy]

  def index
    @list_of_logs = current_user.logs.includes(monuments_to_logs: :monument).order(created_at: :desc)
    monument_ids = @list_of_logs.flat_map(&:monument_ids).uniq
    @monument_ratings = Review.where(monument_id: monument_ids).group(:monument_id).average(:rating).transform_values { |v| v&.round(1) }
    @monument_distances = fetch_distances_for_monument_ids(monument_ids)
    render({ :template => "log_templates/index" })
  end

  def new
    render({ :template => "log_templates/new" })
  end

  def edit
    the_id = params.fetch("path_id")
    @the_log = current_user.logs.find(the_id)
    render({ :template => "log_templates/edit" })
  rescue ActiveRecord::RecordNotFound
    redirect_to("/logs", { :alert => "Log not found." })
  end

  def show
    the_id = params.fetch("path_id")

    matching_logs = Log.where({ :id => the_id })

    @the_log = matching_logs.at(0)

    render({ :template => "log_templates/show" })
  end

  def create
    the_log = Log.new
    the_log.name = params.fetch("query_name")

    if the_log.valid?
      the_log.save
      UsersLog.create!(user_id: current_user.id, log_id: the_log.id)
      monument_ids = Array(params[:monument_ids]).reject(&:blank?).map(&:to_i).uniq
      monument_ids.each do |mid|
        MonumentsLog.create!(log_id: the_log.id, monument_id: mid)
      end
      redirect_to("/logs", { :notice => "Log created successfully." })
    else
      redirect_to("/logs", { :alert => the_log.errors.full_messages.to_sentence })
    end
  end

  def update
    the_id = params.fetch("path_id")
    the_log = Log.where({ :id => the_id }).at(0)

    the_log.name = params.fetch("query_name")

    if the_log.valid?
      the_log.save
      redirect_to("/logs/#{the_log.id}", { :notice => "Log updated successfully." } )
    else
      redirect_to("/logs/#{the_log.id}", { :alert => the_log.errors.full_messages.to_sentence })
    end
  end

  def destroy
    the_id = params.fetch("path_id")
    the_log = current_user.logs.find_by(id: the_id)
    unless the_log
      redirect_to("/logs", { :alert => "Log not found." })
      return
    end

    the_log.destroy
    redirect_to("/logs", { :notice => "Log deleted successfully." })
  end

  private

  def fetch_distances_for_monument_ids(monument_ids)
    return {} if monument_ids.blank?
    key = ENV["GOOGLE_MAPS_API_KEY"]
    return monument_ids.index_with { nil } if key.blank?
    Monument.where(id: monument_ids).each_with_object({}) do |monument, hash|
      next unless monument.latitude.present? && monument.longitude.present?
      center = city_center_for(monument.city)
      next unless center
      hash[monument.id] = distance_miles(center[:lat], center[:lng], monument.latitude, monument.longitude, key)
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
