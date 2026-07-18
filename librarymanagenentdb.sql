CREATE DATABASE library_management;
USE library_management;
CREATE TABLE authors (
    author_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    nationality VARCHAR(50)
);
CREATE TABLE books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    isbn VARCHAR(20) UNIQUE,
    author_id INT,
    genre VARCHAR(50),
    published_year YEAR,
    total_copies INT DEFAULT 1,
    available_copies INT DEFAULT 1,
    FOREIGN KEY (author_id) REFERENCES authors(author_id)
);
CREATE TABLE members (
    member_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    join_date DATE DEFAULT (CURRENT_DATE)
);
CREATE TABLE borrow_records (
    record_id INT AUTO_INCREMENT PRIMARY KEY,
    book_id INT,
    member_id INT,
    borrow_date DATE DEFAULT (CURRENT_DATE),
    due_date DATE,
    return_date DATE,
    FOREIGN KEY (book_id) REFERENCES books(book_id),
    FOREIGN KEY (member_id) REFERENCES members(member_id)
);
INSERT INTO authors (first_name, last_name, nationality) VALUES
('George', 'Orwell', 'British'),
('J.K.', 'Rowling', 'British');
INSERT INTO books (title, isbn, author_id, genre, published_year, total_copies, available_copies) VALUES
('1984', '9780451524935', 1, 'Dystopian', 1949, 5, 5),
('Harry Potter and the Sorcerer''s Stone', '9780590353427', 2, 'Fantasy', 1997, 3, 3);
INSERT INTO members (first_name, last_name, email, phone) VALUES
('Alice', 'Smith', 'alice@example.com', '9876543210'),
('Bob', 'Johnson', 'bob@example.com', '9123456780');
INSERT INTO borrow_records (book_id, member_id, due_date) VALUES
(1, 1, DATE_ADD(CURRENT_DATE, INTERVAL 14 DAY));
UPDATE books SET available_copies = available_copies - 1 WHERE book_id = 1;