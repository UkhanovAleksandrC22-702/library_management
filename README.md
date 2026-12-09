# Библиотечная система

Лабораторный практикум «Современные фреймворки в веб-разработке». Вариант 3.

## ЛР 1 — Установка RoR, Hello World и PostgreSQL

Проект library_management на Ruby 3.3.0, Rails 7.1.6 и PostgreSQL 14. Первоначальная главная страница показывает дату, время и начальное количество книг (0).

## ЛР 2 — MVC и статические страницы на Slim

Добавлены Slim, PagesController с действиями home, about, contact, общий layout и навигация. Маршруты: /, /about, /contact. На главной странице выводятся дата, время и случайная фраза о чтении. Контакты демонстрационные.

## ЛР 3 — ActiveRecord: модели и миграции

Созданы четыре модели и таблицы. Внешние ключи добавлены через t.references.

| Модель | Поля (без служебных id и timestamps) |
|---|---|
| Author | name:string, biography:text |
| Book | title:string, isbn:string, publication_year:integer, author:references |
| Member | name:string, email:string, phone:string |
| Borrowing | book:references, member:references, borrowed_on:date, due_on:date, returned_on:date |

После появления модели Book главная страница показывает реальное количество книг.

## ЛР 4 — ActiveRecord: ассоциации и seed-файл

Реализованы связи Author has_many :books / Book belongs_to :author, Book has_many :borrowings / Borrowing belongs_to :book, Member has_many :borrowings / Borrowing belongs_to :member.

В db/seeds.rb добавлены 3 вымышленных автора, 5 книг, 4 читателя и 2 выдачи. Повторный запуск не дублирует записи.

## Запуск

При установленных Ruby, Bundler и PostgreSQL:

    bundle install
    bin/rails db:create
    bin/rails db:migrate
    bin/rails db:seed
    bin/rails server

Открыть http://localhost:3000. Для подключения к PostgreSQL можно задать PGHOST, PGPORT, PGUSER, PGPASSWORD. По умолчанию используется локальное подключение. Базы: library_management_development и library_management_test.

## Проверка

    bin/rails runner script/check_database.rb
    bin/rails routes
    RAILS_ENV=test bin/rails db:migrate
    bin/rails test
    bin/rails runner script/check_models.rb
    bin/rails runner script/check_associations.rb

В консоли (bin/rails console) после db:seed на чистой базе:

    Author.count
    Book.count
    Member.count
    Borrowing.count
    Author.first.books
    Member.first.borrowings
    Book.first.borrowings
    Borrowing.first.book
    Borrowing.first.member

Ожидаемое количество записей: 3 автора, 5 книг, 4 читателя, 2 выдачи. Скрипт check_models.rb проверяет типы полей, создание и чтение записей в транзакции с откатом. GitHub Actions выполняет автоматические проверки с PostgreSQL 14.
