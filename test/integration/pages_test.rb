require "test_helper"

class PagesTest < ActionDispatch::IntegrationTest
  test "главная страница показывает дату, время и количество книг" do
    get root_path
    assert_response :success
    assert_select "h1", "Библиотечная система"
    assert_match(/Текущая дата: \d{2}\.\d{2}\.\d{4}/, response.body)
    assert_match(/Текущее время: \d{2}:\d{2}:\d{2}/, response.body)
    assert_select "p", "Количество книг: #{Book.count}"
    assert_select "blockquote", count: 1
    assert_includes PagesController::QUOTES, css_select("blockquote").first.text
  end

  test "все статические страницы и навигация доступны" do
    [root_path, about_path, contact_path].each do |path|
      get path
      assert_response :success
      assert_select "nav a[href=?]", root_path
      assert_select "nav a[href=?]", about_path
      assert_select "nav a[href=?]", contact_path
    end
    assert_select "a[href=?]", "mailto:library@example.com"
  end
end
