# Проверка создания и чтения записей без изменения постоянных данных.
expected_types = {
  Author => { name: :string, biography: :text },
  Book => { title: :string, isbn: :string, publication_year: :integer, author_id: :integer },
  Member => { name: :string, email: :string, phone: :string },
  Borrowing => { book_id: :integer, member_id: :integer, borrowed_on: :date, due_on: :date, returned_on: :date }
}
expected_types.each do |model, fields|
  fields.each do |field, type|
    actual = model.columns_hash.fetch(field.to_s).type
    raise "#{model}.#{field}: #{actual}, ожидалось #{type}" unless actual == type
  end
  puts "#{model.table_name}: типы полей корректны"
end

ActiveRecord::Base.transaction do
  author = Author.create!(name: "Тестовый автор", biography: "Проверка модели")
  book = Book.create!(title: "Тестовая книга", isbn: "TEST-001", publication_year: 2020, author_id: author.id)
  member = Member.create!(name: "Тестовый читатель", email: "test@example.com", phone: "+7 000 000-00-00")
  borrowing = Borrowing.create!(book_id: book.id, member_id: member.id, borrowed_on: Date.current, due_on: Date.current + 14)
  raise "Запись не найдена" unless Author.find(author.id) == author && Book.find(book.id) == book && Member.find(member.id) == member && Borrowing.find(borrowing.id) == borrowing
  puts "Создание и чтение записей четырёх моделей: OK"
  raise ActiveRecord::Rollback
end
