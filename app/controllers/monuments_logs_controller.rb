class MonumentsLogsController < ApplicationController
  before_action :authenticate_user!, only: [:destroy]

  def index
    matching_monuments_logs = MonumentsLog.all

    @list_of_monuments_logs = matching_monuments_logs.order({ :created_at => :desc })

    render({ :template => "monuments_log_templates/index" })
  end

  def show
    the_id = params.fetch("path_id")

    matching_monuments_logs = MonumentsLog.where({ :id => the_id })

    @the_monuments_log = matching_monuments_logs.at(0)

    render({ :template => "monuments_log_templates/show" })
  end

  def create
    the_monuments_log = MonumentsLog.new
    the_monuments_log.monument_id = params.fetch("query_monument_id")
    the_monuments_log.log_id = params.fetch("query_log_id")

    if the_monuments_log.valid?
      the_monuments_log.save
      redirect_to("/monuments_logs", { :notice => "Monuments log created successfully." })
    else
      redirect_to("/monuments_logs", { :alert => the_monuments_log.errors.full_messages.to_sentence })
    end
  end

  def update
    the_id = params.fetch("path_id")
    the_monuments_log = MonumentsLog.where({ :id => the_id }).at(0)

    the_monuments_log.monument_id = params.fetch("query_monument_id")
    the_monuments_log.log_id = params.fetch("query_log_id")

    if the_monuments_log.valid?
      the_monuments_log.save
      redirect_to("/monuments_logs/#{the_monuments_log.id}", { :notice => "Monuments log updated successfully." } )
    else
      redirect_to("/monuments_logs/#{the_monuments_log.id}", { :alert => the_monuments_log.errors.full_messages.to_sentence })
    end
  end

  def destroy
    the_id = params.fetch("path_id")
    the_monuments_log = MonumentsLog.find_by(id: the_id)
    unless the_monuments_log && current_user.log_ids.include?(the_monuments_log.log_id)
      redirect_to("/logs", { :alert => "Not allowed." })
      return
    end

    the_monuments_log.destroy

    redirect_to = params[:redirect_to].presence
    if redirect_to.present?
      redirect_to(redirect_to, { :notice => "Monument removed from log." })
    else
      redirect_to("/monuments_logs", { :notice => "Monuments log deleted successfully." })
    end
  end
end
