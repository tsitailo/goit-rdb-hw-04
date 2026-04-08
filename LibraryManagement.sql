CREATE DATABASE IF NOT EXISTS LibraryManagement;
USE LibraryManagement;

-- Таблиця authors
CREATE TABLE authors (
    author_id INT AUTO_INCREMENT PRIMARY KEY,
    author_name VARCHAR(255) NOT NULL
) ENGINE=InnoDB;

-- Таблиця genres
CREATE TABLE genres (
    genre_id INT AUTO_INCREMENT PRIMARY KEY,
    genre_name VARCHAR(255) NOT NULL
) ENGINE=InnoDB;

-- Таблиця users
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL
) ENGINE=InnoDB;

-- Таблиця books
CREATE TABLE books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    publication_year YEAR,
    author_id INT,
    genre_id INT,
    CONSTRAINT fk_books_authors
        FOREIGN KEY (author_id) REFERENCES authors(author_id),
    CONSTRAINT fk_books_genres
        FOREIGN KEY (genre_id) REFERENCES genres(genre_id)
) ENGINE=InnoDB;

-- Таблиця borrowed_books
CREATE TABLE borrowed_books (
    borrow_id INT AUTO_INCREMENT PRIMARY KEY,
    book_id INT,
    user_id INT,
    borrow_date DATE NOT NULL,
    return_date DATE NULL,
    CONSTRAINT fk_borrowed_books_books
        FOREIGN KEY (book_id) REFERENCES books(book_id),
    CONSTRAINT fk_borrowed_books_users
        FOREIGN KEY (user_id) REFERENCES users(user_id)
) ENGINE=InnoDB;

-- Тестові дані для authors
INSERT INTO authors (author_name) VALUES
('Тарас Шевченко'),
('Джоан Роулінг');

-- Тестові дані для genres
INSERT INTO genres (genre_name) VALUES
('Поезія'),
('Фентезі');

-- Тестові дані для users
INSERT INTO users (username, email) VALUES
('ivan_petrenko', 'ivan@example.com'),
('olena_sydorenko', 'olena@example.com');

-- Тестові дані для books
INSERT INTO books (title, publication_year, author_id, genre_id) VALUES
('Harry Potter and the Philosopher''s Stone', 1997, 1, 1),
('The Shining', 1977, 2, 2);

-- Тестові дані для borrowed_books
INSERT INTO borrowed_books (book_id, user_id, borrow_date, return_date) VALUES
(1, 1, '2026-04-01', '2026-04-10'),
(2, 2, '2026-04-03', NULL);