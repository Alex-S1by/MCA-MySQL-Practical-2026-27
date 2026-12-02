/*
Purpose:
Creates a Department table.

Concepts:
PRIMARY KEY, AUTO_INCREMENT, NOT NULL,
UNIQUE and DEFAULT.
*/

USE college_db;

CREATE TABLE IF NOT EXISTS department
(
    department_id INT PRIMARY KEY AUTO_INCREMENT,

    department_name VARCHAR(50) NOT NULL UNIQUE,

    building VARCHAR(50) DEFAULT 'Main Block'
);

-- Display table structure
DESCRIBE department;

