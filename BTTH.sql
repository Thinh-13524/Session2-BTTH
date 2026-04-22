CREATE DATABASE dtb_ss02;
USE dtb_ss02;
-- tạo cột
CREATE TABLE books (
	book_id CHAR(5) PRIMARY KEY,
    book_name VARCHAR(200) NOT NULL,
    quantity INT NOT NULL CHECK(quantity >= 0),
    rental_price DECIMAL(10, 2) DEFAULT 5000
);
-- sửa cột
ALTER TABLE books
-- thêm cột
ADD COLUMN date_input DATETIME;

CREATE TABLE BORROW_BOOKS (
	borrow_id INT AUTO_INCREMENT PRIMARY KEY,
    book_id CHAR(5),
    borrow_date DATE DEFAULT(CURRENT_DATE),
	CONSTRAINT FOREIGN KEY (book_id) REFERENCES books(book_id)
);
-- xóa cột
ALTER TABLE books
DROP COLUMN date_input;
-- chỉnh sửa kiểu dữ liệu
ALTER TABLE books 
MODIFY COLUMN quantity double;

ALTER TABLE borrow_books
MODIFY COLUMN borrow_date DATETIME DEFAULT(CURRENT_TIMESTAMP);

ALTER TABLE books 
RENAME COLUMN book_name TO title;

ALTER TABLE books
MODIFY COLUMN rental_price DECIMAL(10, 2) DEFAULT 10000;
