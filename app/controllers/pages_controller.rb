class PagesController < ApplicationController
  QUOTES = [
    "Каждая книга — возможность узнать что-то новое.",
    "Чтение открывает двери в другие миры.",
    "Хорошая книга становится собеседником."
  ].freeze

  def home
    @current_time = Time.current
    @books_count = Book.count
    @quote = QUOTES.sample
  end

  def about
  end

  def contact
  end
end
