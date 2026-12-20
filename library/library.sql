CREATE TABLE readers
(
    reader_id SERIAL PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    phone VARCHAR(20) UNIQUE NOT NULL
);
CREATE TABLE books
(
    isbn VARCHAR(20) PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    publication_year INT CHECK(publication_year >= 800 AND publication_year <= 2099)
);
CREATE TABLE autor
(
    id_autor SERIAL PRIMARY KEY,
    name_autor VARCHAR(255) NOT NULL
);
CREATE TABLE club
(
    club_id SERIAL PRIMARY KEY,
    club_name VARCHAR(255) NOT NULL
);
CREATE TABLE members
(
    reader_id INT,
    club_id INT,
    stat BOOLEAN NOT NULL DEFAULT TRUE,
    PRIMARY KEY (reader_id, club_id),
    FOREIGN KEY (reader_id) REFERENCES readers(reader_id),
    FOREIGN KEY (club_id) REFERENCES club(club_id)
);
CREATE TABLE meets
(
    meet_id SERIAL PRIMARY KEY,
    isbn VARCHAR(20),
    club_id INT,
    meet_date DATE,
    meet_place VARCHAR(255),
    FOREIGN KEY (isbn) REFERENCES books(isbn),
    FOREIGN KEY (club_id) REFERENCES club(club_id)
);
CREATE TABLE authorship
(
    isbn_book VARCHAR(20),
    id_autor INT,
    PRIMARY KEY (isbn_book, id_autor),
    FOREIGN KEY (isbn_book) REFERENCES books(isbn),
    FOREIGN KEY (id_autor) REFERENCES autor(id_autor)
);
CREATE TABLE loan
(
    loan_id SERIAL PRIMARY KEY,
    reader_id INT NOT NULL,
    isbn_book VARCHAR(20) NOT NULL,
    loan_date DATE NOT NULL,
    return_date DATE NOT NULL,
    actual_return_date DATE,
    FOREIGN KEY (reader_id) REFERENCES readers(reader_id),
    FOREIGN KEY (isbn_book) REFERENCES books(isbn),
    CHECK (return_date >= loan_date),
    CHECK (actual_return_date IS NULL OR actual_return_date >= loan_date)
);
INSERT INTO readers (full_name, phone) VALUES
('Александр Морозов', '+7-900-100-00-01'),
('Екатерина Волкова', '+7-900-100-00-02'),
('Дмитрий Соколов', '+7-900-100-00-03'),
('Анастасия Кузнецова', '+7-900-100-00-04'),
('Максим Попов', '+7-900-100-00-05'),
('Мария Васильева', '+7-900-100-00-06'),
('Артём Петров', '+7-900-100-00-07'),
('Дарья Смирнова', '+7-900-100-00-08'),
('Илья Новиков', '+7-900-100-00-09'),
('Полина Фёдорова', '+7-900-100-00-10'),
('Кирилл Морозов', '+7-900-100-00-11'),
('София Павлова', '+7-900-100-00-12'),
('Михаил Козлов', '+7-900-100-00-13'),
('Алиса Лебедева', '+7-900-100-00-14'),
('Никита Семёнов', '+7-900-100-00-15'),
('Виктория Егорова', '+7-900-100-00-16'),
('Даниил Захаров', '+7-900-100-00-17'),
('Елизавета Орлова', '+7-900-100-00-18'),
('Роман Андреев', '+7-900-100-00-19'),
('Ксения Макарова', '+7-900-100-00-20'),
('Тимофей Николаев', '+7-900-100-00-21'),
('Валерия Григорьева', '+7-900-100-00-22'),
('Глеб Романов', '+7-900-100-00-23'),
('Арина Виноградова', '+7-900-100-00-24'),
('Егор Богданов', '+7-900-100-00-25'),
('Вероника Михайлова', '+7-900-100-00-26'),
('Павел Фомин', '+7-900-100-00-27'),
('Ольга Белова', '+7-900-100-00-28'),
('Владислав Комаров', '+7-900-100-00-29'),
('Татьяна Жукова', '+7-900-100-00-30');
select * from readers;
select count(*) from readers;
INSERT INTO books (isbn, title, publication_year)
VALUES
('978-5-17-118103-1', 'Война и мир', 1869),
('978-5-17-112393-2', 'Преступление и наказание', 1866),
('978-5-389-25352-0', 'Мастер и Маргарита', 1967),
('978-5-699-86985-5', 'Золотой телёнок', 1931),
('978-5-00001-000-1', 'Пикник на обочине', 1972),
('978-5-00001-000-2', 'Властелин колец', 1954),
('978-5-00001-000-3', 'Хоббит', 1937),
('978-5-00001-000-4', 'Гарри Поттер и философский камень', 1997),
('978-5-17-181944-6', 'Ведьмак. Последнее желание', 1993),
('978-5-00001-000-5', 'Игра престолов', 1996),
('978-5-00001-000-6', 'Дюна', 1965),
('978-5-04-120736-6', '451 градус по Фаренгейту', 1953),
('978-5-04-156778-1', '1984', 1949),
('978-5-17-063309-8', 'О дивный новый мир', 1932),
('978-5-04-199854-7', 'Цветы для Элджернона', 1966),
('978-5-04-119120-7', 'Убийство в Восточном экспрессе', 1934),
('978-5-00001-000-7', 'И никого не стало', 1939),
('978-5-17-081371-1', 'Собака Баскервилей', 1902),
('978-5-00001-000-8', 'Убийство Роджера Экройда', 1926),
('978-5-04-101945-7', 'Девушка с татуировкой дракона', 2005),
('978-5-389-12899-6', 'Этюд в багровых тонах', 1887),
('978-5-04-117008-0', 'Граф Монте-Кристо', 1844),
('978-5-699-68331-4', 'Три мушкетёра', 1844),
('978-5-04-092294-9', 'Остров сокровищ', 1883),
('978-5-389-24896-0', 'Джейн Эйр', 1847),
('978-5-00001-000-9', 'Гордость и предубеждение', 1813),
('978-5-17-114560-6', 'Маленький принц', 1943),
('978-5-17-087921-2', 'Алхимик', 1988),
('978-5-17-100799-7', 'Американские боги', 2001),
('978-5-17-090294-1', 'Никогде', 1996),
('978-5-00001-001-0', 'Сияние', 1977),
('978-5-00001-001-1', 'Оно', 1986),
('978-5-00001-001-2', 'Дракула', 1897),
('978-5-00001-001-3', 'Франкенштейн', 1818),
('978-5-17-103602-7', 'Солярис', 1961),
('978-5-00001-001-4', 'Трудно быть богом', 1964),
('978-5-00001-001-5', 'Автостопом по галактике', 1979),
('978-5-00001-001-6', 'Марсианин', 2011),
('978-5-00001-001-7', 'Имя розы', 1980),
('978-5-00001-001-8', 'Парфюмер', 1985),
('978-5-04-177293-2', 'Благие знамения', 1990),
('978-5-00001-001-9', 'Талисман', 1984);
select count(*) from books;
INSERT INTO autor (name_autor)
VALUES
('Лев Толстой'),
('Фёдор Достоевский'),
('Михаил Булгаков'),
('Илья Ильф'),
('Евгений Петров'),
('Аркадий Стругацкий'),
('Борис Стругацкий'),
('Джон Рональд Руэл Толкин'),
('Джоан Роулинг'),
('Анджей Сапковский'),
('Джордж Мартин'),
('Фрэнк Герберт'),
('Рэй Брэдбери'),
('Джордж Оруэлл'),
('Олдос Хаксли'),
('Дэниел Киз'),
('Агата Кристи'),
('Артур Конан Дойл'),
('Стиг Ларссон'),
('Александр Дюма'),
('Роберт Льюис Стивенсон'),
('Шарлотта Бронте'),
('Джейн Остин'),
('Антуан де Сент-Экзюпери'),
('Пауло Коэльо'),
('Нил Гейман'),
('Стивен Кинг'),
('Брэм Стокер'),
('Мэри Шелли'),
('Станислав Лем'),
('Дуглас Адамс'),
('Энди Вейер'),
('Умберто Эко'),
('Патрик Зюскинд'),
('Терри Пратчетт'),
('Питер Страуб');
select count(*) from autor;
INSERT INTO club (club_name)
VALUES
('Фанаты Фэнтези'),
('Детективщики');
SELECT * FROM club;
INSERT INTO members (reader_id, club_id, stat)
VALUES
-- Фанаты Фэнтези
(1, 1, TRUE),
(6, 1, TRUE),
(9, 1, TRUE),
(12, 1, TRUE),
(17, 1, TRUE),
(23, 1, TRUE),
-- Детективщики(3, 2, TRUE),
(8, 2, TRUE),
(14, 2, TRUE),
(20, 2, TRUE),
-- и вашим и нашим
(5, 1, TRUE),
(5, 2, TRUE),
(11, 1, TRUE),
(11, 2, TRUE);
select * from members;
select
c.club_name,
count (m.reader_id) as member_count
from club c
left join members m on c.club_id = m.club_id
GROUP BY c.club_id, c.club_name;
SELECT
    r.reader_id,
    r.full_name,
    c.club_name,
    m.stat
FROM members m
JOIN readers r ON m.reader_id = r.reader_id
JOIN club c ON m.club_id = c.club_id
ORDER BY c.club_id, r.reader_id;
INSERT INTO meets (isbn, club_id, meet_date, meet_place)
VALUES
--Фанаты Фэнтези
('978-5-00001-000-2', 1, '2026-01-18', 'Читальный зал библиотеки'),
('978-5-17-181944-6', 1, '2026-02-22', 'Конференц-зал библиотеки'),
('978-5-00001-000-4', 1, '2026-04-12', 'Читальный зал библиотеки'),
('978-5-17-100799-7', 1, '2026-06-21', 'Книжный зал библиотеки'),
('978-5-04-177293-2', 1, '2026-09-13', 'Конференц-зал библиотеки'),
--Детективщики('978-5-04-119120-7', 2, '2026-01-25', 'Читальный зал библиотеки'),
('978-5-17-081371-1', 2, '2026-03-15', 'Конференц-зал библиотеки'),
('978-5-00001-000-8', 2, '2026-05-17', 'Читальный зал библиотеки'),
('978-5-389-12899-6', 2, '2026-07-19', 'Книжный зал библиотеки'),
('978-5-04-101945-7', 2, '2026-10-11', 'Конференц-зал библиотеки');
SELECT
    c.club_name,
    COUNT(m.meet_id) AS meets_count
FROM club c
LEFT JOIN meets m ON c.club_id = m.club_id
GROUP BY c.club_id, c.club_name;
SELECT id_autor, name_autor
FROM autor
ORDER BY id_autor;
SELECT isbn, title
FROM books
ORDER BY title;
INSERT INTO authorship (isbn_book, id_autor)
VALUES
-- Война и мир — Лев Толстой
('978-5-17-118103-1', 1),
-- Преступление и наказание — Фёдор Достоевский
('978-5-17-112393-2', 2),
-- Мастер и Маргарита — Михаил Булгаков
('978-5-389-25352-0', 3),
-- Золотой телёнок — Илья Ильф и Евгений Петров
('978-5-699-86985-5', 4),
('978-5-699-86985-5', 5),
-- Пикник на обочине — Аркадий и Борис Стругацкие
('978-5-00001-000-1', 6),
('978-5-00001-000-1', 7),
-- Властелин колец — Джон Толкин
('978-5-00001-000-2', 8),
-- Хоббит — Джон Толкин
('978-5-00001-000-3', 8),
-- Гарри Поттер и философский камень — Джоан Роулинг
('978-5-00001-000-4', 9),
-- Ведьмак. Последнее желание — Анджей Сапковский
('978-5-17-181944-6', 10),
-- Игра престолов — Джордж Мартин
('978-5-00001-000-5', 11),
-- Дюна — Фрэнк Герберт
('978-5-00001-000-6', 12),
-- 451 градус по Фаренгейту — Рэй Брэдбери
('978-5-04-120736-6', 13),
-- 1984 — Джордж Оруэлл
('978-5-04-156778-1', 14),
-- О дивный новый мир — Олдос Хаксли
('978-5-17-063309-8', 15),
-- Цветы для Элджернона — Дэниел Киз
('978-5-04-199854-7', 16),
-- Убийство в Восточном экспрессе — Агата Кристи
('978-5-04-119120-7', 17),
-- И никого не стало — Агата Кристи
('978-5-00001-000-7', 17),
-- Собака Баскервилей — Артур Конан Дойл
('978-5-17-081371-1', 18),
-- Убийство Роджера Экройда — Агата Кристи
('978-5-00001-000-8', 17),
-- Девушка с татуировкой дракона — Стиг Ларссон
('978-5-04-101945-7', 19),
-- Этюд в багровых тонах — Артур Конан Дойл
('978-5-389-12899-6', 18),
-- Граф Монте-Кристо — Александр Дюма
('978-5-04-117008-0', 20),
-- Три мушкетёра — Александр Дюма
('978-5-699-68331-4', 20),
-- Остров сокровищ — Роберт Льюис Стивенсон
('978-5-04-092294-9', 21),
-- Джейн Эйр — Шарлотта Бронте
('978-5-389-24896-0', 22),
-- Гордость и предубеждение — Джейн Остин
('978-5-00001-000-9', 23),
-- Маленький принц — Антуан де Сент-Экзюпери
('978-5-17-114560-6', 24),
-- Алхимик — Пауло Коэльо
('978-5-17-087921-2', 25),
-- Американские боги — Нил Гейман
('978-5-17-100799-7', 26),
-- Никогде — Нил Гейман
('978-5-17-090294-1', 26),
-- Сияние — Стивен Кинг
('978-5-00001-001-0', 27),
-- Оно — Стивен Кинг
('978-5-00001-001-1', 27),
-- Дракула — Брэм Стокер
('978-5-00001-001-2', 28),
-- Франкенштейн — Мэри Шелли
('978-5-00001-001-3', 29),
-- Солярис — Станислав Лем
('978-5-17-103602-7', 30),
-- Трудно быть богом — Аркадий и Борис Стругацкие
('978-5-00001-001-4', 6),
('978-5-00001-001-4', 7),
-- Автостопом по галактике — Дуглас Адамс
('978-5-00001-001-5', 31),
-- Марсианин — Энди Вейер
('978-5-00001-001-6', 32),
-- Имя розы — Умберто Эко
('978-5-00001-001-7', 33),
-- Парфюмер — Патрик Зюскинд
('978-5-00001-001-8', 34),
-- Благие знамения — Терри Пратчетт и Нил Гейман
('978-5-04-177293-2', 35),
('978-5-04-177293-2', 26),
-- Талисман — Стивен Кинг и Питер Страуб('978-5-00001-001-9', 27),
('978-5-00001-001-9', 36);
SELECT COUNT(*) FROM authorship;
INSERT INTO authorship (isbn_book, id_autor)
VALUES ('978-5-00001-001-9', 27);
SELECT
    b.title,
    a.name_autor
FROM authorship ash
JOIN books b ON ash.isbn_book = b.isbn
JOIN autor a ON ash.id_autor = a.id_autor
ORDER BY b.title;INSERT INTO loan
(reader_id, isbn_book, loan_date, return_date, actual_return_date)
VALUES
-- Книги возвращены
(1, '978-5-17-118103-1', '2026-01-10', '2026-01-24', '2026-01-22'),
(2, '978-5-17-112393-2', '2026-01-15', '2026-01-29', '2026-01-28'),
(3, '978-5-389-25352-0', '2026-02-01', '2026-02-15', '2026-02-14'),
(4, '978-5-699-86985-5', '2026-02-10', '2026-02-24', '2026-02-20'),
(5, '978-5-00001-000-1', '2026-03-01', '2026-03-15', '2026-03-18'),
(6, '978-5-00001-000-2', '2026-03-05', '2026-03-19', '2026-03-17'),
(7, '978-5-00001-000-3', '2026-03-20', '2026-04-03', '2026-04-01'),
(8, '978-5-00001-000-4', '2026-04-01', '2026-04-15', '2026-04-12'),
(9, '978-5-17-181944-6', '2026-04-10', '2026-04-24', '2026-04-23'),
(10, '978-5-00001-000-5', '2026-04-20', '2026-05-04', '2026-05-02'),
(11, '978-5-00001-000-6', '2026-05-01', '2026-05-15', '2026-05-14'),
(12, '978-5-04-120736-6', '2026-05-10', '2026-05-24', '2026-05-20'),
(13, '978-5-04-156778-1', '2026-05-20', '2026-06-03', '2026-06-05'),
(14, '978-5-17-063309-8', '2026-06-01', '2026-06-15', '2026-06-13'),
(15, '978-5-04-199854-7', '2026-06-10', '2026-06-24', '2026-06-22'),
(16, '978-5-04-119120-7', '2026-06-20', '2026-07-04', '2026-07-02'),
(17, '978-5-00001-000-7', '2026-07-01', '2026-07-15', '2026-07-14'),
(18, '978-5-17-081371-1', '2026-07-10', '2026-07-24', '2026-07-21'),
(19, '978-5-00001-000-8', '2026-07-20', '2026-08-03', '2026-08-05'),
(20, '978-5-04-101945-7', '2026-08-01', '2026-08-15', '2026-08-12'),
(21, '978-5-389-12899-6', '2026-08-10', '2026-08-24', '2026-08-23'),
(22, '978-5-04-117008-0', '2026-09-01', '2026-09-15', '2026-09-14'),
(23, '978-5-699-68331-4', '2026-09-10', '2026-09-24', '2026-09-20'),
-- Книги ещё на руках, срок возврата не наступил
(24, '978-5-04-092294-9', '2026-12-10', '2026-12-24', NULL),
(25, '978-5-389-24896-0', '2026-12-11', '2026-12-25', NULL),
(26, '978-5-00001-000-9', '2026-12-12', '2026-12-26', NULL),
(27, '978-5-17-114560-6', '2026-12-13', '2026-12-27', NULL),
(28, '978-5-17-087921-2', '2026-12-14', '2026-12-28', NULL),
(29, '978-5-17-100799-7', '2026-12-15', '2026-12-29', NULL),
(30, '978-5-17-090294-1', '2026-12-16', '2026-12-30', NULL),
-- Просроченные книги
(1, '978-5-00001-001-0', '2026-11-01', '2026-11-15', NULL),
(3, '978-5-00001-001-1', '2026-11-05', '2026-11-19', NULL),
(5, '978-5-00001-001-2', '2026-11-10', '2026-11-24', NULL),
(7, '978-5-00001-001-3', '2026-11-15', '2026-11-29', NULL),
(9, '978-5-17-103602-7', '2026-11-20', '2026-12-04', NULL),
(12, '978-5-00001-001-4', '2026-11-22', '2026-12-06', NULL),
(15, '978-5-00001-001-5', '2026-11-25', '2026-12-09', NULL),
(18, '978-5-00001-001-6', '2026-11-28', '2026-12-12', NULL),
(22, '978-5-00001-001-7', '2026-12-01', '2026-12-15', NULL),
(25, '978-5-00001-001-8', '2026-12-03', '2026-12-17', NULL);
SELECT
    COUNT(*) AS total_loans,
    COUNT(actual_return_date) AS returned,
    COUNT(*) - COUNT(actual_return_date) AS not_returned
FROM loan;
SELECT
    loan_id,
    reader_id,
    isbn_book,
    loan_date,
    return_date
FROM loan
WHERE actual_return_date IS NULL
AND return_date < CURRENT_DATE;













--повторение
SELECT * FROM readers

SELECT reader_id FROM readers
where reader_id <=15

SELECT * FROM readers
where reader_id >=15

SELECT * FROM readers
where reader_id >15
ORDER BY full_name

SELECT title, publication_year FROM books
ORDER BY publication_year ASC

SELECT title, publication_year FROM books
WHERE publication_year BETWEEN 1900 AND 2000
ORDER BY publication_year DESC

SELECT title, publication_year FROM books
WHERE title ILIKE '%убийство%'
ORDER BY publication_year

SELECT title, publication_year FROM books
WHERE title ILIKE '%мир%' AND publication_year BETWEEN 1850 and 2000
ORDER BY publication_year

SELECT * FROM books
ORDER BY publication_year DESC
LIMIT 5

INSERT INTO readers
 (full_name, phone) VALUES
('Иван Сергеевич Петров', +7-900-100-00-31)

UPDATE readers
SET phone = '+7-900-100-00-31'
WHERE reader_id = 31;
UPDATE readers
SET phone = '+7-900-100-00-99'
WHERE full_name = 'Иван Сергеевич Петров';

DELETE FROM readers
WHERE reader_id = 31;

SELECT
b.title, a.name_autor
FROM books b
JOIN authorship ash on b.isbn = ash.isbn_book
JOIN autor a on ash.id_autor = a.id_autor
ORDER BY b.title;

SELECT 
r.full_name, 
c.club_name
FROM readers r
LEFT JOIN members m on r.reader_id = m.reader_id
LEFT JOIN club c on m.club_id = c.club_id 
ORDER BY c.club_id;
SELECT
r.full_name,
b.title,
l.loan_date,
l.return_date
FROM readers r
LEFT JOIN loan l on l.reader_id = r.reader_id
LEFT JOIN books b on l.isbn_book = b.isbn;
SELECT
r.full_name,
l.reader_id,
r.phone
FROM readers r
LEFT JOIN loan l on l.reader_id = r.reader_id
WHERE l.loan_id is null;

SELECT
a.name_autor,
COUNT (ash.isbn_book) as all_books
FROM autor a
JOIN authorship ash on ash.id_autor=a.id_autor
GROUP BY a.id_autor, a.name_autor
ORDER BY all_books DESC;
SELECT
r.full_name,
COUNT (l.loan_date) as all_loan
FROM readers r
LEFT JOIN loan l on l.reader_id=r.reader_id
GROUP BY r.reader_id,r.full_name
ORDER BY all_loan DESC;
SELECT
a.name_autor,
COUNT (ash.isbn_book) as all_books
FROM autor a
JOIN authorship ash on ash.id_autor=a.id_autor
GROUP BY a.id_autor, a.name_autor
HAVING COUNT (ash.isbn_book) > 1
ORDER BY all_books DESC;
SELECT
c.club_name,
COUNT (m.reader_id) as player
FROM club c
LEFT JOIN members m on m.club_id = c.club_id
GROUP BY c.club_id, c.club_name
HAVING COUNT (m.reader_id) > 5
ORDER BY player DESC;
SELECT AVG(all_loan)
FROM (
    SELECT
        r.reader_id,
        COUNT(l.loan_id) AS all_loan
    FROM readers r
    LEFT JOIN loan l ON l.reader_id = r.reader_id
    GROUP BY r.reader_id
) AS reader_loans;



SELECT full_name
FROM readers
WHERE reader_id
IN (SELECT reader_id
FROM loan
WHERE isbn_book 
IN (SELECT isbn
FROM books
where title = 'Война и мир') );
SELECT isbn, title
FROM books
WHERE title = 'Война и мир';
SELECT *
FROM loan
WHERE isbn_book = '978-5-17-118103-1';
SELECT *
FROM readers
WHERE reader_id IN (
    SELECT reader_id
    FROM loan
    WHERE isbn_book = '978-5-17-118103-1'
);
SELECT reader_id, isbn_book
FROM loan
WHERE isbn_book IN (
    SELECT isbn
    FROM books
    WHERE title = 'Война и мир'
);