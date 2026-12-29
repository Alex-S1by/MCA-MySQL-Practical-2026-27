/*
Purpose:
Creates a Course table.

Requirements:
1. Unique course ID
2. Course name cannot be NULL
3. Course code must be unique
4. Duration must be greater than zero
5. Course fee cannot be negative
6. Status defaults to Active
*/

USE college_db;

CREATE TABLE IF NOT EXISTS course
(
    course_id INT PRIMARY KEY AUTO_INCREMENT,

    course_name VARCHAR(100) NOT NULL,

    course_code VARCHAR(20) UNIQUE,

    duration INT CHECK (duration > 0),

    course_fee DECIMAL(8,2) CHECK (course_fee >= 0),

    status VARCHAR(20) DEFAULT 'Active'
);

-- Display table structure
DESCRIBE course;

-- Display all tables
SHOW TABLES;