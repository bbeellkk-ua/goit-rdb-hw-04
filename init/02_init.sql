-- 2. Заповніть таблиці простими видуманими тестовими даними.
-- Достатньо одного-двох рядків у кожну таблицю.

USE LibraryManagement;

-- Populate tables with test data

INSERT INTO authors (author_name) VALUES
('Тарас Шевченко'),
('Ліна Костенко');

INSERT INTO genres (genre_name) VALUES
('Поезія'),
('Фантастика');

INSERT INTO books (title, publication_year, author_id, genre_id) VALUES
('Кобзар', 1960, 1, 1),
('Маруся Чурай', 1979, 2, 1);

INSERT INTO users (username, email) VALUES
('ivan_petrenko', 'ivan@example.com'),
('olena_shevchuk', 'olena@example.com');

INSERT INTO borrowed_books (book_id, user_id, borrow_date, return_date) VALUES
(1, 1, '2025-03-01', '2025-03-15'),
(2, 2, '2025-03-10', NULL);
