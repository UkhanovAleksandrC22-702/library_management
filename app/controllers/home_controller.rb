class HomeController < ApplicationController
  def index
    @current_time = Time.current
    @books_count = 0
  end
end
