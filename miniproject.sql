CREATE DATABASE library_management;
USE library_management;

CREATE TABLE Reader (
    reader_id INT AUTO_INCREMENT PRIMARY KEY,
    reader_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15),
    register_date DATE
);

ALTER TABLE Reader
ADD email VARCHAR(100);

ALTER TABLE Reader
ADD CONSTRAINT uq_email UNIQUE (email);

CREATE TABLE Book (
    book_id INT PRIMARY KEY,
    book_title VARCHAR(150) NOT NULL,
    author VARCHAR(100),
    publish_year INT CHECK (publish_year >= 1900)
);

ALTER TABLE Book
MODIFY author VARCHAR(150);

CREATE TABLE Borrow (
    reader_id INT,
    book_id INT,
    borrow_date DATE,
    return_date DATE
);

ALTER TABLE Borrow
ADD CONSTRAINT chk_return_date
CHECK (return_date IS NULL OR return_date >= borrow_date);

INSERT INTO Reader (reader_id, reader_name, phone, register_date, email) VALUES
(1, 'Nguyễn Văn An', '0901234567', '2024-09-01', 'an.nguyen@gmail.com'),
(2, 'Trần Thị Bình', '0912345678', '2024-09-05', 'binh.tran@gmail.com'),
(3, 'Lê Minh Châu', '0923456789', '2024-09-10', 'chau.le@gmail.com');

INSERT INTO Book (book_id, book_title, author, publish_year) VALUES
(101, 'Lập trình C căn bản', 'Nguyễn Văn A', 2018),
(102, 'Cơ sở dữ liệu', 'Trần Thị B', 2020),
(103, 'Lập trình Java', 'Lê Minh C', 2019),
(104, 'Hệ quản trị MySQL', 'Phạm Văn D', 2021);

INSERT INTO Borrow (reader_id, book_id, borrow_date, return_date) VALUES
(1, 101, '2024-09-15', NULL),
(1, 102, '2024-09-15', '2024-09-25'),
(2, 103, '2024-09-18', NULL);

UPDATE Borrow
SET return_date = '2024-10-01'
WHERE reader_id = 1;

UPDATE Book
SET publish_year = 2023
WHERE publish_year >= 2021;

DELETE FROM Borrow
WHERE borrow_date < '2024-09-18';

SELECT * FROM Reader;
SELECT * FROM Book;
SELECT * FROM Borrow;

SELECT 
    r.reader_name,
    b.book_title,
    br.borrow_date,
    br.return_date
FROM Borrow br
JOIN Reader r ON br.reader_id = r.reader_id
JOIN Book b ON br.book_id = b.book_id;
