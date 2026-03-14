class MonumentsController < ApplicationController
  def index
    matching_monuments = Monument.all

    @list_of_monuments = matching_monuments.order({ :created_at => :desc })

    render({ :template => "monument_templates/index" })
  end

  def search
    q = params[:q].to_s.strip
    monuments = if q.present?
      pattern = "%#{q}%"
Monument.where("LOWER(name) LIKE LOWER(?)", pattern).limit(20)
    else
      Monument.none
    end
    render json: monuments.map { |m| { id: m.id, name: m.name.presence || "Monument ##{m.id}" } }
  end

  def show
    the_id = params.fetch("path_id")
    matching_monuments = Monument.where({ :id => the_id })
    @the_monument = matching_monuments.at(0)

    if @the_monument.nil?
      redirect_to root_path, alert: "Monument not found."
      return
    end

    reviews = @the_monument.reviews
    @average_rating = reviews.average(:rating)&.round(1) # one decimal, nil if no reviews
    @featured_reviews = reviews.order(created_at: :desc).limit(5)
    @all_reviews_count = reviews.count
    @google_maps_api_key = ENV["GOOGLE_MAPS_API_KEY"]

    render({ :template => "monument_templates/show" })
  end

  def create
    the_monument = Monument.new
    the_monument.location_id = params.fetch("query_location_id")
    the_monument.description = params.fetch("query_description")
    the_monument.image = params.fetch("query_image")
    the_monument.name = params.fetch("query_name")
    the_monument.date_of_significance = params.fetch("query_date_of_significance")
    the_monument.wikipedia_link = params.fetch("query_wikipedia_link")
    the_monument.address_1 = params.fetch("query_address_1")
    the_monument.address_2 = params.fetch("query_address_2")
    the_monument.city = params.fetch("query_city")
    the_monument.state = params.fetch("query_state")
    the_monument.country = params.fetch("query_country")
    the_monument.zip = params.fetch("query_zip")
    the_monument.latitude = params.fetch("query_latitude")
    the_monument.longitude = params.fetch("query_longitude")
    the_monument.monuments_to_logs_count = params.fetch("query_monuments_to_logs_count")
    the_monument.reviews_count = params.fetch("query_reviews_count")

    if the_monument.valid?
      the_monument.save
      redirect_to("/monuments", { :notice => "Monument created successfully." })
    else
      redirect_to("/monuments", { :alert => the_monument.errors.full_messages.to_sentence })
    end
  end

  def update
    the_id = params.fetch("path_id")
    the_monument = Monument.where({ :id => the_id }).at(0)

    the_monument.location_id = params.fetch("query_location_id")
    the_monument.description = params.fetch("query_description")
    the_monument.image = params.fetch("query_image")
    the_monument.name = params.fetch("query_name")
    the_monument.date_of_significance = params.fetch("query_date_of_significance")
    the_monument.wikipedia_link = params.fetch("query_wikipedia_link")
    the_monument.address_1 = params.fetch("query_address_1")
    the_monument.address_2 = params.fetch("query_address_2")
    the_monument.city = params.fetch("query_city")
    the_monument.state = params.fetch("query_state")
    the_monument.country = params.fetch("query_country")
    the_monument.zip = params.fetch("query_zip")
    the_monument.latitude = params.fetch("query_latitude")
    the_monument.longitude = params.fetch("query_longitude")
    the_monument.monuments_to_logs_count = params.fetch("query_monuments_to_logs_count")
    the_monument.reviews_count = params.fetch("query_reviews_count")

    if the_monument.valid?
      the_monument.save
      redirect_to("/monuments/#{the_monument.id}", { :notice => "Monument updated successfully." } )
    else
      redirect_to("/monuments/#{the_monument.id}", { :alert => the_monument.errors.full_messages.to_sentence })
    end
  end

  def destroy
    the_id = params.fetch("path_id")
    the_monument = Monument.where({ :id => the_id }).at(0)

    the_monument.destroy

    redirect_to("/monuments", { :notice => "Monument deleted successfully." } )
  end
end
