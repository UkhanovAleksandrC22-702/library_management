# Запускать после db:seed на чистой учебной базе.
expected = { Author => 3, Book => 5, Member => 4, Borrowing => 2 }
expected.each do |model, count|
  raise "#{model}: ожидалось #{count}, найдено #{model.count}" unless model.count == count
  puts "#{model}: #{model.count}"
end

author = Author.first
member = Member.first
raise "Author.first.books: неверные данные" unless author.books.count == 2 && author.books.all? { |b| b.author == author }
raise "Member.first.borrowings: неверные данные" unless member.borrowings.count == 1 && member.borrowings.first.member == member
borrowing = member.borrowings.first
raise "Book.borrowings: неверные данные" unless borrowing.book.borrowings.include?(borrowing)
puts "Author.first.books: #{author.books.pluck(:title).join(', ')}"
puts "Member.first.borrowings: #{member.borrowings.map { |b| b.book.title }.join(', ')}"
puts "Ассоциации работают."
