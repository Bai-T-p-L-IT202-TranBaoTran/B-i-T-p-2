CREATE DATABASE IF NOT EXISTS book_worm;
USE book_worm;

CREATE TABLE IF NOT EXISTS authors(
id INT AUTO_INCREMENT PRIMARY KEY,
full_name VARCHAR(150) NOT NULL,
birth_year INT,
nationality VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS books(
id INT AUTO_INCREMENT PRIMARY KEY,
book_name VARCHAR(200) NOT NULL,
category VARCHAR(100),
author_id INT,
price DECIMAL(10,2) NOT NULL DEFAULT 0 CHECK(price>=0),
publish_year INT,
FOREIGN KEY(author_id) REFERENCES authors(id)
);

CREATE TABLE IF NOT EXISTS customers(
id INT AUTO_INCREMENT PRIMARY KEY,
full_name VARCHAR(150) NOT NULL,
email VARCHAR(150) UNIQUE,
phone VARCHAR(20) UNIQUE,
registration_date DATE DEFAULT(CURRENT_DATE)
);

INSERT INTO authors(full_name,birth_year,nationality) VALUES
('Nguyen Nhat Anh',1955,'Vietnam'),
('Agatha Christie',1890,'UK'),
('Dale Carnegie',1888,'USA');

INSERT INTO books(book_name,category,author_id,price,publish_year) VALUES
('Mat Biec','Van hoc',1,50000,1990),
('Cho toi xin mot ve di tuoi tho','Van hoc',1,60000,2008),
('Murder on the Orient Express','Trinh tham',2,120000,1934),
('And Then There Were None','Trinh tham',2,130000,1939),
('Dac Nhan Tam','Ky nang',3,90000,1936),
('How to Stop Worrying','Ky nang',3,95000,1948),
('Another Book 1','Van hoc',1,70000,2000),
('Another Book 2','Ky nang',3,80000,2010);

INSERT INTO customers(full_name,email,phone) VALUES
('Tran Van A','a@gmail.com','0123456789'),
('Le Thi B','b@gmail.com','0123456788'),
('Pham Van C','c@gmail.com','0123456787'),
('Hoang Thi D','d@gmail.com','0123456786'),
('Nguyen Van E','e@gmail.com','0123456785');

SELECT * FROM authors;
SELECT * FROM books;
SELECT * FROM customers;

INSERT INTO customers(full_name,email,phone) VALUES('Test Trung Email','a@gmail.com','0999999999');

INSERT INTO customers(full_name,email,phone) VALUES('Test Trung Phone','new@gmail.com','0123456789');