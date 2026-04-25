-- 1. TẠO DATABASE
CREATE DATABASE BookWorm;
USE BookWorm;
-- 2. BẢNG AUTHORS (TÁC GIẢ)
CREATE TABLE authors (
    id INT PRIMARY KEY AUTO_INCREMENT,        
    full_name VARCHAR(100) NOT NULL,         
    birth_year INT,                          
    nationality VARCHAR(50)                
);
-- 3. BẢNG BOOKS (SÁCH)
CREATE TABLE books (
    id INT PRIMARY KEY AUTO_INCREMENT,      
    book_name VARCHAR(150) NOT NULL,          
    category VARCHAR(100),                    
    author_id INT,                            
    price DECIMAL(12,2) NOT NULL DEFAULT 0    
          CHECK (price >= 0),                 
    publish_year INT,                         
    FOREIGN KEY (author_id) REFERENCES authors(id)
);

-- 4. BẢNG CUSTOMERS (KHÁCH HÀNG)
CREATE TABLE customers (
    id INT PRIMARY KEY AUTO_INCREMENT,        
    full_name VARCHAR(100) NOT NULL,         
    
    email VARCHAR(100) NOT NULL UNIQUE,       
    phone VARCHAR(15) NOT NULL UNIQUE,        
    
registration_date DATETIME DEFAULT CURRENT_TIMESTAMP
);