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
ADD COLUMN date_input DATE;

CREATE TABLE BORROW_BOOKS (
	borrow_id INT AUTO_INCREMENT PRIMARY KEY,
    book_id CHAR(5) NOT NULL,
    borrow_date DATE DEFAULT(CURRENT_DATE),
	CONSTRAINT FOREIGN KEY (book_id) REFERENCES books(book_id)
);
