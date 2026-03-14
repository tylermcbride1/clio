class UsersLogsController < ApplicationController
  def index
    matching_users_logs = UsersLog.all

    @list_of_users_logs = matching_users_logs.order({ :created_at => :desc })

    render({ :template => "users_log_templates/index" })
  end

  def show
    the_id = params.fetch("path_id")

    matching_users_logs = UsersLog.where({ :id => the_id })

    @the_users_log = matching_users_logs.at(0)

    render({ :template => "users_log_templates/show" })
  end

  def create
    the_users_log = UsersLog.new
    the_users_log.user_id = params.fetch("query_user_id")
    the_users_log.log_id = params.fetch("query_log_id")

    if the_users_log.valid?
      the_users_log.save
      redirect_to("/users_logs", { :notice => "Users log created successfully." })
    else
      redirect_to("/users_logs", { :alert => the_users_log.errors.full_messages.to_sentence })
    end
  end

  def update
    the_id = params.fetch("path_id")
    the_users_log = UsersLog.where({ :id => the_id }).at(0)

    the_users_log.user_id = params.fetch("query_user_id")
    the_users_log.log_id = params.fetch("query_log_id")

    if the_users_log.valid?
      the_users_log.save
      redirect_to("/users_logs/#{the_users_log.id}", { :notice => "Users log updated successfully." } )
    else
      redirect_to("/users_logs/#{the_users_log.id}", { :alert => the_users_log.errors.full_messages.to_sentence })
    end
  end

  def destroy
    the_id = params.fetch("path_id")
    the_users_log = UsersLog.where({ :id => the_id }).at(0)

    the_users_log.destroy

    redirect_to("/users_logs", { :notice => "Users log deleted successfully." } )
  end
end
