class ReviewsController < ApplicationController
  PER_PAGE = 10

  before_action :authenticate_user!, only: [:index, :edit, :update, :destroy]

  def index
    base = current_user.reviews.joins(:monument).order(created_at: :desc)
    q = params[:q].to_s.strip
    if q.present?
      pattern = "%#{q}%"
      base = base.where(
        "LOWER(reviews.title) LIKE LOWER(?) OR LOWER(monuments.name) LIKE LOWER(?) OR LOWER(reviews.description) LIKE LOWER(?)",
        pattern, pattern, pattern
      )
    end
    @total_count = base.count
    @total_pages = [1, (@total_count.to_f / PER_PAGE).ceil].max
    @page = (params[:page].presence || 1).to_i.clamp(1, @total_pages)
    @list_of_reviews = base.offset((@page - 1) * PER_PAGE).limit(PER_PAGE)
    render({ :template => "review_templates/index" })
  end

  def show
    the_id = params.fetch("path_id")
    matching_reviews = Review.where({ :id => the_id })
    @the_review = matching_reviews.at(0)
    render({ :template => "review_templates/show" })
  end

  def edit
    @the_review = current_user.reviews.find(params[:path_id])
    render({ :template => "review_templates/edit" })
  rescue ActiveRecord::RecordNotFound
    redirect_to("/reviews", { :alert => "Review not found." })
  end

  def create
    the_review = Review.new
    the_review.title = params.fetch("query_title")
    the_review.rating = params.fetch("query_rating")
    the_review.description = params.fetch("query_description")
    the_review.user_id = current_user.id
    the_review.monument_id = params.fetch("query_monument_id")

    if the_review.valid?
      the_review.save
      redirect_to("/reviews", { :notice => "Review created successfully." })
    else
      redirect_to("/reviews", { :alert => the_review.errors.full_messages.to_sentence })
    end
  end

  def update
    the_review = current_user.reviews.find_by(id: params[:path_id])
    unless the_review
      redirect_to("/reviews", { :alert => "Review not found." })
      return
    end

    the_review.title = params.fetch("query_title")
    the_review.rating = params.fetch("query_rating")
    the_review.description = params.fetch("query_description")

    if the_review.valid?
      the_review.save
      redirect_to("/reviews", { :notice => "Review updated successfully." })
    else
      redirect_to("/reviews/#{the_review.id}/edit", { :alert => the_review.errors.full_messages.to_sentence })
    end
  end

  def destroy
    the_review = current_user.reviews.find_by(id: params[:path_id])
    unless the_review
      redirect_to("/reviews", { :alert => "Review not found." })
      return
    end
    the_review.destroy
    redirect_to("/reviews", { :notice => "Review deleted successfully." })
  end
end
