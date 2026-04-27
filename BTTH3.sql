-- Tao database
CREATE DATABASE BookWorkdb;
USE BookWorkdb;

-- bang tac gia 
CREATE TABLE authors ( 
	id INT PRIMARY KEY AUTO_INCREMENT,
	full_name VARCHAR(30) NOT NULL,
	birth_year INT,
	nationality VARCHAR(30)
);
-- bang SACH 
CREATE TABLE books ( 
	id INT PRIMARY KEY AUTO_INCREMENT,
	book_name VARCHAR(30) NOT NULL,
	category VARCHAR(30),
	author_id INT,
	price DECIMAL(12,2) NOT NULL DEFAULT 0 CHECK (price >= 0),
	publish_year INT,
	FOREIGN KEY (author_id) REFERENCES authors(id)
);
-- bang khach hang  
CREATE TABLE customers ( 
	id INT PRIMARY KEY AUTO_INCREMENT,
	full_name VARCHAR(30) NOT NULL,
	email VARCHAR(50) NOT NULL UNIQUE,
	phone VARCHAR(10) NOT NULL UNIQUE,
	registration_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP 
);
-- Them du lieu 
-- them tac gia 
INSERT INTO Authors (author_name, nationality) 
VALUES 
('Nguyễn Nhật Ánh', 'Việt Nam'),
('Conan Doyle', 'Anh'),
('Dale Carnegie', 'Mỹ');
INSERT INTO Books (book_name, category, author_id, price, publish_year) 
VALUES 
('Mắt Biếc', 'Văn học', 1, 110000, 1990),
('Cho tôi xin một vé đi tuổi thơ', 'Văn học', 1, 85000, 2008),
('Án mạng trên chuyến tàu cao tốc Phương Đông', 'Trinh thám', 2, 135000, 1934),
('Vụ ám thát ông Roger Ackroyd', 'Trinh thám', 2, 120000, 1926),
('Đắc Nhân Tâm', 'Kỹ năng', 3, 95000, 1936),
('Quẳng gánh lo đi và vui sống', 'Kỹ năng', 3, 88000, 1948),
('Ngồi khóc trên cây', 'Văn học', 1, 99000, 2013),
('Hẹn đẹp như mơ', 'Văn học', 2, 150000, 1950);
INSERT INTO Customers (customer_name, email, phone) 
VALUES 
('Phạm Việt Thành', 'thanh.pv@gmail.com', '0901234567'),
('Lê Văn Tám', 'tam.le@yahoo.com', '0912345678'),
('Nguyễn Thị Minh', 'minh.ng@hotmail.com', '0988776655'),
('Trần Hoàng Nam', 'nam.th@gmail.com', '0933445566'),
('Đặng Mỹ Linh', 'linh.dm@outlook.com', '0977112233');
-- EMAIL BI TRUNG 
INSERT INTO customers (customer_name,email, phone) 
VALUES 
('Nguyễn Thị Minh', 'minh.ng@hotmail.com', '0988776677'); 
-- se xay ra loi Duplicate entry 'vana@gmail.com' for key 'email'( xuat hien 2 email trung nhau)
-- In ra danh sách các cuốn sách thuộc thể loại "Trinh thám" CÓ giá bán dưới 100.000đ.
SELECT * FROM books 
WHERE category = 'trinh thám' AND price < 100000;
-- Tìm những khách hàng sử dụng email của Google.
SELECT * FROM customers
WHERE email LIKE '@gmail.com';
-- Lấy ra top 3 cuốn sách đắt tiền nhất trong cửa hàng.
SELECT * FROM books 
ORDER BY price DESC
LIMIT 3;
-- Nhân dịp lễ lớn, nhà sách giảm giá 10% cho TẤT CẢ sách được xuất bản trước năm 2020. Hãy viết lệnh để thực hiện việc cập nhật giá đồng loạt.
UPDATE books
SET price = price * 0.9
WHERE publish_year < 2020;  