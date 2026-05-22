CREATE DATABASE library_db;
USE library_db;

CREATE TABLE books (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100) NOT NULL,
    author VARCHAR(100),
    category VARCHAR(50),
    total_copies INT NOT NULL,
    available_copies INT NOT NULL
);

CREATE TABLE members (
    member_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    join_date DATE,
    status ENUM('active', 'inactive') DEFAULT 'active'
);

CREATE TABLE book_issues (
    issue_id INT PRIMARY KEY AUTO_INCREMENT,
    book_id INT,
    member_id INT,
    issue_date DATE NOT NULL,
    due_date DATE NOT NULL,
    return_date DATE,
    FOREIGN KEY (book_id) REFERENCES books(book_id) ON DELETE CASCADE,
    FOREIGN KEY (member_id) REFERENCES members(member_id) ON DELETE CASCADE
);

-- Insert sample books
INSERT INTO books (title, author, category, total_copies, available_copies)
VALUES
('The Great Gatsby', 'F. Scott Fitzgerald', 'Fiction', 5, 5),
('To Kill a Mockingbird', 'Harper Lee', 'Fiction', 3, 3),
('The Lean Startup', 'Eric Ries', 'Business', 4, 4),
('Clean Code', 'Robert C. Martin', 'Programming', 2, 2);

-- Insert sample members
INSERT INTO members (name, email, join_date, status)
VALUES
('Alice Johnson', 'alice@email.com', '2023-01-10', 'active'),
('Bob Smith', 'bob@email.com', '2023-02-15', 'active'),
('Charlie Brown', 'charlie@email.com', '2023-03-01', 'inactive');

-- Insert sample issues
INSERT INTO book_issues (book_id, member_id, issue_date, due_date, return_date)
VALUES
(1, 1, '2023-04-01', '2023-04-15', NULL),
(2, 2, '2023-04-03', '2023-04-18', '2023-04-12'),
(3, 1, '2023-04-05', '2023-04-20', NULL);

INSERT INTO books (title, author, category, total_copies, available_copies)
VALUES ('Python Crash Course', 'Eric Matthes', 'Programming', 6, 6);

UPDATE books 
SET available_copies = available_copies - 1 
WHERE book_id = 1;

DELETE FROM members WHERE member_id = 3;

INSERT INTO book_issues (book_id, member_id, issue_date, due_date)
VALUES (4, 2, CURDATE(), DATE_ADD(CURDATE(), INTERVAL 14 DAY));

UPDATE books SET available_copies = available_copies - 1 WHERE book_id = 4;

UPDATE book_issues
SET return_date = CURDATE()
WHERE issue_id = 1;

UPDATE books SET available_copies = available_copies + 1 WHERE book_id = 1;

SELECT SUM(available_copies) AS total_available_books FROM books;

SELECT m.name, b.title, bi.issue_date, bi.due_date, bi.return_date
FROM book_issues bi
JOIN members m ON bi.member_id = m.member_id
JOIN books b ON bi.book_id = b.book_id;

SELECT b.title, m.name, bi.due_date 
FROM book_issues bi
JOIN books b ON bi.book_id = b.book_id
JOIN members m ON bi.member_id = m.member_id
WHERE bi.return_date IS NULL AND bi.due_date < CURDATE();

SELECT b.title, COUNT(bi.issue_id) AS times_borrowed
FROM book_issues bi
JOIN books b ON bi.book_id = b.book_id
GROUP BY b.title
ORDER BY times_borrowed DESC
LIMIT 5;