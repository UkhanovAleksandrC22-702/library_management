# Учебные данные: вымышленные авторы, издания и контакты читателей.
# Повторный запуск обновляет эти же записи, не удаляя остальные данные.
ActiveRecord::Base.transaction do
  authors = [
    ["Анна Лескова", "Пишет рассказы о природе и путешествиях."],
    ["Илья Северин", "Автор исторической прозы."],
    ["Мария Речная", "Пишет о науке и повседневной жизни."]
  ].map do |name, biography|
    author = Author.find_or_initialize_by(name: name)
    author.update!(biography: biography)
    author
  end

  books = [
    ["Тропы северного леса", "9780000000019", 2019, authors[0]],
    ["Дорога к озеру", "9780000000026", 2021, authors[0]],
    ["Хроники старого города", "9780000000033", 2020, authors[1]],
    ["Наука рядом", "9780000000040", 2022, authors[2]],
    ["Обычные открытия", "9780000000057", 2024, authors[2]]
  ].map do |title, isbn, year, author|
    book = Book.find_or_initialize_by(isbn: isbn)
    book.update!(title: title, publication_year: year, author: author)
    book
  end

  members = [
    ["Алексей Смирнов", "reader1@example.com", "+7 000 000-00-01"],
    ["Елена Орлова", "reader2@example.com", "+7 000 000-00-02"],
    ["Дмитрий Волков", "reader3@example.com", "+7 000 000-00-03"],
    ["Ольга Соколова", "reader4@example.com", "+7 000 000-00-04"]
  ].map do |name, email, phone|
    member = Member.find_or_initialize_by(email: email)
    member.update!(name: name, phone: phone)
    member
  end

  [
    [books[0], members[0], Date.new(2026, 12, 1), Date.new(2026, 12, 15), nil],
    [books[2], members[1], Date.new(2026, 11, 12), Date.new(2026, 11, 26), Date.new(2026, 11, 24)]
  ].each do |book, member, borrowed_on, due_on, returned_on|
    borrowing = Borrowing.find_or_initialize_by(book: book, member: member, borrowed_on: borrowed_on)
    borrowing.update!(due_on: due_on, returned_on: returned_on)
  end
end
puts "Учебные данные добавлены: 3 автора, 5 книг, 4 читателя, 2 выдачи."
