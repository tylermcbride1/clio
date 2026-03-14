Rails.application.routes.draw do
  root to: "pages#home"
  get("/", { :controller => "pages", :action => "home" })

  # Routes for the Review resource:

  # CREATE
  post("/insert_review", { :controller => "reviews", :action => "create" })

  # READ
  get("/reviews", { :controller => "reviews", :action => "index" })
  get("/reviews/:path_id/edit", { :controller => "reviews", :action => "edit" })

  get("/reviews/:path_id", { :controller => "reviews", :action => "show" })

  # UPDATE

  post("/modify_review/:path_id", { :controller => "reviews", :action => "update" })

  # DELETE
  get("/delete_review/:path_id", { :controller => "reviews", :action => "destroy" })

  #------------------------------

  # Routes for the Monuments log resource:

  # CREATE
  post("/insert_monuments_log", { :controller => "monuments_logs", :action => "create" })

  # READ
  get("/monuments_logs", { :controller => "monuments_logs", :action => "index" })

  get("/monuments_logs/:path_id", { :controller => "monuments_logs", :action => "show" })

  # UPDATE

  post("/modify_monuments_log/:path_id", { :controller => "monuments_logs", :action => "update" })

  # DELETE
  get("/delete_monuments_log/:path_id", { :controller => "monuments_logs", :action => "destroy" })

  #------------------------------

  # Routes for the Users log resource:

  # CREATE
  post("/insert_users_log", { :controller => "users_logs", :action => "create" })

  # READ
  get("/users_logs", { :controller => "users_logs", :action => "index" })

  get("/users_logs/:path_id", { :controller => "users_logs", :action => "show" })

  # UPDATE

  post("/modify_users_log/:path_id", { :controller => "users_logs", :action => "update" })

  # DELETE
  get("/delete_users_log/:path_id", { :controller => "users_logs", :action => "destroy" })

  #------------------------------

  # Routes for the Log resource:

  # CREATE
  post("/insert_log", { :controller => "logs", :action => "create" })

  # READ
  get("/logs", { :controller => "logs", :action => "index" })
  get("/logs/new", { :controller => "logs", :action => "new" })
  get("/logs/:path_id/edit", { :controller => "logs", :action => "edit" })

  get("/logs/:path_id", { :controller => "logs", :action => "show" })

  # UPDATE

  post("/modify_log/:path_id", { :controller => "logs", :action => "update" })

  # DELETE
  get("/delete_log/:path_id", { :controller => "logs", :action => "destroy" })

  #------------------------------

  # Routes for the Monument resource (defined before devise so /monuments/:id is matched)
  # CREATE
  post("/insert_monument", { :controller => "monuments", :action => "create" })

  # READ
  get "/monuments", to: "monuments#index"
  get "/monuments/search", to: "monuments#search"
  get "/monuments/:path_id", to: "monuments#show", constraints: { path_id: /\d+/ }

  # UPDATE
  post("/modify_monument/:path_id", { :controller => "monuments", :action => "update" })

  # DELETE
  get("/delete_monument/:path_id", { :controller => "monuments", :action => "destroy" })

  devise_for :users

  #------------------------------

  # This is a blank app! Pick your first screen, build out the RCAV, and go from there. E.g.:
  # get("/your_first_screen", { :controller => "pages", :action => "first" })
end
