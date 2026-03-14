module ApplicationHelper
  # City center coordinates for distance/travel time from Google Directions API.
  # Returns { lat: Float, lng: Float } or nil if city unknown.
  def city_center_for(city)
    return nil if city.blank?
    centers = {
      "Chicago" => { lat: 41.8781, lng: -87.6298 }
    }
    centers[city]
  end

  # Renders a rating (e.g. 4.2) as bold number plus 5 stars with fractional fill for the last star.
  # rating: Float or nil (nil/blank => "No reviews" and empty stars).
  def star_rating_display(rating)
    if rating.blank?
      return content_tag(:span, "No reviews", class: "clio-rating-text") +
        content_tag(:span, "☆☆☆☆☆", class: "clio-stars-empty")
    end

    value = rating.to_f.round(1)
    full = value.floor
    fraction = value - full
    pct = (fraction * 100).round

    # 5 stars: full ★, then one partial (clipped), then empty ☆
    stars = "★" * full
    if fraction > 0
      # Show only (pct)% of one star by clipping the wrapper width (in em)
      partial = content_tag(:span, "★", class: "clio-star-partial-wrap", style: "width: #{fraction}em;")
      stars += partial
    end
    stars += "☆" * (5 - full - (fraction > 0 ? 1 : 0))

    content_tag(:span, value.to_s, class: "clio-rating-number") +
      " " +
      content_tag(:span, raw(stars), class: "clio-stars")
  end
end
