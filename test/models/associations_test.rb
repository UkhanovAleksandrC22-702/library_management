require "test_helper"

class AssociationsTest < ActiveSupport::TestCase
  test "seed-файл создаёт нужное количество связанных записей и не дублирует их" do
    2.times { load Rails.root.join("db/seeds.rb") }
    assert_equal 3, Author.count
    assert_equal 5, Book.count
    assert_equal 4, Member.count
    assert_equal 2, Borrowing.count

    author = Author.find_by!(name: "Анна Лескова")
    assert_equal 2, author.books.count
    assert author.books.all? { |book| book.author == author }

    member = Member.find_by!(email: "reader1@example.com")
    assert_equal 1, member.borrowings.count
    borrowing = member.borrowings.first
    assert_equal member, borrowing.member
    assert_includes borrowing.book.borrowings, borrowing
    assert_nil borrowing.returned_on
    assert_not_nil Borrowing.find_by!(member: Member.find_by!(email: "reader2@example.com")).returned_on
  end
end
