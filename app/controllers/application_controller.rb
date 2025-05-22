class ApplicationController < ActionController::Base
  before_action :track_visits, if: -> { request.format.html? }

  private

  def track_visits
    session[:visit_count] ||= 0
    session[:visit_count] += 1

    session[:last_visited] ||= Time.current
    @last_visited = session[:last_visited]
    session[:last_visited] = Time.current

    session[:page_visits] ||= {}
    path = request.path
    session[:page_visits][path] ||= 0
    session[:page_visits][path] += 1

    @visit_count = session[:visit_count]
    @page_visit_count = session[:page_visits][path]
  end
end
