require "test_helper"

class PagesTest < ActionDispatch::IntegrationTest
  test "главная страница показывает дату, время и начальное количество книг" do
    get root_path
    assert_response :success
    assert_select "h1", "Библиотечная система"
    assert_match(/Текущая дата: \d{2}\.\d{2}\.\d{4}/, response.body)
    assert_match(/Текущее время: \d{2}:\d{2}:\d{2}/, response.body)
    assert_select "p", "Количество книг: 0"
  end
end
