/*
--------------------------------------------------
Course  : MySQL Practical
Session : Day 01
Topic   : Library Database
Purpose : Create library_db with BOOK and MEMBER
--------------------------------------------------
*/

-- Create database
CREATE DATABASE IF NOT EXISTS library_db;

-- Select database
USE library_db;

-- =========================================
-- TABLE 1: BOOK
-- =========================================

CREATE TABLE IF NOT EXISTS book
(
    book_id INT PRIMARY KEY AUTO_INCREMENT,

    title VARCHAR(100) NOT NULL,

    isbn VARCHAR(20) UNIQUE,

    price DECIMAL(8,2) CHECK (price > 0),

    publication_year INT CHECK (publication_year >= 1900)
);

-- =========================================
-- TABLE 2: MEMBER
-- =========================================

CREATE TABLE IF NOT EXISTS member
(
    member_id INT PRIMARY KEY AUTO_INCREMENT,

    member_name VARCHAR(100) NOT NULL,

    email VARCHAR(100) UNIQUE,

    membership_type VARCHAR(30) DEFAULT 'Regular',

    age INT CHECK (age >= 18)
);

-- Display tables
SHOW TABLES;

-- Display BOOK structure
DESCRIBE book;

-- Display MEMBER structure
DESCRIBE member;

-- Insert books
INSERT INTO book
(title, isbn, price, publication_year)
VALUES
('Database Management Systems', 'ISBN1001', 550.00, 2022),
('Python Programming', 'ISBN1002', 450.00, 2023);

-- Insert members
INSERT INTO member
(member_name, email, age)
VALUES
('Alex', 'alex@gmail.com', 22),
('Arun', 'arun@gmail.com', 25);

-- Display records
SELECT * FROM book;

SELECT * FROM member;