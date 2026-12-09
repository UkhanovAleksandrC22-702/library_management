# Библиотечная система

Лабораторный практикум «Современные фреймворки в веб-разработке». Вариант 3.

## ЛР 1 — Установка RoR, Hello World и PostgreSQL

Проект library_management на Ruby 3.3.0, Rails 7.1.6 и PostgreSQL 14. Корневой маршрут ведёт в HomeController#index. Главная страница показывает дату, время и начальное количество книг (0).

## Запуск

При установленных Ruby, Bundler и PostgreSQL:

    bundle install
    bin/rails db:create
    bin/rails db:migrate
    bin/rails server

Открыть http://localhost:3000. Для подключения к PostgreSQL можно задать PGHOST, PGPORT, PGUSER, PGPASSWORD. По умолчанию используется локальное подключение. Базы: library_management_development и library_management_test.

## Проверка

    bin/rails runner script/check_database.rb
    bin/rails routes
    RAILS_ENV=test bin/rails db:migrate
    bin/rails test

