DROP DATABASE IF EXISTS KiemTraThucHanh;
CREATE DATABASE KiemTraThucHanh;
USE KiemTraThucHanh;

CREATE TABLE Category (
    category_id INT PRIMARY KEY NOT NULL,
    category_name VARCHAR(100) NOT NULL,
    description VARCHAR(255)
);

CREATE TABLE Book (
    book_id INT PRIMARY KEY NOT NULL,
    title VARCHAR(150) NOT NULL,
    status INT DEFAULT 1,
    publish_date DATE,
    price DECIMAL(10,2),
    id_category INT,
    author_name VARCHAR(100) NOT NULL,
    FOREIGN KEY (id_category) REFERENCES Category(category_id)
);

CREATE TABLE BookOrder (
    order_id INT PRIMARY KEY NOT NULL,
    customer_name VARCHAR(200) NOT NULL,
    book_id INT,
    order_date DATE,
    delivery_date DATE
);

INSERT INTO Category (category_id, category_name, description) 
VALUES
	(101, 'IT & Tech', 'Sách lập trình'),
	(102, 'Bussiness', 'Sách kinh doanh'),
	(103, 'Novel', 'Tiểu thuyết');

INSERT INTO Book (book_id, title, status, publish_date, price, author_name, id_category)
VALUES
	(1, 'Clean Code', 1, '2020-05-10', 500000, 'Robert C.Martin', 101),
	(2, 'Đắc Nhân Tâm', 0, '2018-08-20', 150000, 'Dale Carnegie', 102),
	(3, 'Javascript Nâng Cao', 1, '2023-01-15', 350000, 'Kyle Simpson', 101),
	(4, 'Nhà Giả Kim', 0, '2015-11-25', 120000, 'Paulo Coelho', 103);

INSERT INTO BookOrder (order_id, customer_name, book_id, order_date, delivery_date)
VALUES
(101, 'Nguyen Hai Nam', 1, '2025-01-10', '2025-01-15'),
(102, 'Tran Bao Ngoc', 3, '2025-02-05', '2025-02-10'),
(103, 'Le Hoang Yen', 4, '2025-03-12', NULL);

SELECT price FROM Book
WHERE id_category IN (
    SELECT category_id FROM Category 
    WHERE category_name = 'IT & Tech'
);

SELECT * FROM BookOrder 
WHERE delivery_date IS NULL;

DELETE FROM BookOrder 
WHERE delivery_date < '2025-02-01';

SELECT b.title, c.category_name 
FROM Category AS c
INNER JOIN Book AS b ON c.category_id = b.id_category;