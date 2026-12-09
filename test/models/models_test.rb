require "test_helper"

class ModelsTest < ActiveSupport::TestCase
  test "создание и чтение автора, книги, читателя и выдачи" do
    author = Author.create!(name: "Автор", biography: "Биография")
    book = Book.create!(title: "Книга", isbn: "TEST-001", publication_year: 2020, author_id: author.id)
    member = Member.create!(name: "Читатель", email: "test@example.com", phone: "000")
    borrowing = Borrowing.create!(book_id: book.id, member_id: member.id, borrowed_on: Date.current, due_on: Date.current + 14)
    assert_equal author, Author.find(author.id)
    assert_equal book, Book.find(book.id)
    assert_equal member, Member.find(member.id)
    assert_equal borrowing, Borrowing.find(borrowing.id)
    assert_nil borrowing.returned_on
  end
end
