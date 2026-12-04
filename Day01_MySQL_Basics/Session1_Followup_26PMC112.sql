
/*
--------------------------------------------------
Course  : MySQL Practical
Session : Day 01 Follow-up
Topic   : College Database - DML, DDL and Queries
Purpose : Insert, update and delete records,
          modify table structures and retrieve data.
Database: college_db
--------------------------------------------------
*/

-- Select the college database for this session.
USE college_db;


-- ==================================================
-- PART A: INSERTING DATA
-- ==================================================

-- Exercise 1: Insert department records.
-- Adds Science and Arts departments to the department table.
-- department_id is generated automatically using AUTO_INCREMENT.

INSERT INTO department (department_name, building)
VALUES
('Science', 'Block C'),
('Arts', 'Block D');


-- Exercise 2: Insert student records.
-- Adds four students with their personal and academic details.
-- department_id connects each student to a department.
-- admission_date stores the date of admission.

INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Priya Sharma', 'priya@gmail.com', 19, '2026-06-15', 17),
('Rahul Nair', 'rahul@gmail.com', 22, '2025-06-01', 18),
('Meera Joseph', 'meera@gmail.com', 20, '2026-07-10', 17),
('Amit Singh', 'amit@gmail.com', 18, '2026-06-20', 21);


-- Exercise 3: Insert course records.
-- Adds three courses with their codes, duration and fees.
-- course_fee stores the course fee.
-- status indicates whether the course is Active or Inactive.

INSERT INTO course
(course_name, course_code, duration, course_fee, status)
VALUES
('BSc Computer Science', 'CS101', 3, 45000.00, 'Active'),
('BCom', 'CM101', 3, 30000.00, 'Active'),
('BA English', 'EN101', 3, 25000.00, 'Inactive');


-- ==================================================
-- PART B: MODIFYING DATA (UPDATE AND DELETE)
-- ==================================================

-- Exercise 1: Update a single student record.
-- Changes Arun Kumar's department to department_id 18.
-- student_id is the PRIMARY KEY, so it identifies one student.
-- Safe Update Mode allows this query because it uses a key column.

UPDATE student
SET department_id = 18
WHERE student_id = 1;


-- Exercise 2: Update multiple course records.
-- Increases the fee of every course by 10%.
-- Multiplying by 1.10 adds 10% to the existing fee.
-- Example: 45000 becomes 49500.
-- Execute this statement only once to avoid repeated increases.

UPDATE course
SET course_fee = course_fee * 1.10;


-- Exercise 3: Delete a single student record.
-- Removes Amit Singh from the student table.
-- The WHERE condition ensures that only matching records are deleted.

DELETE FROM student
WHERE student_name = 'Amit Singh';


-- Exercise 4: Safe delete practice.
-- Attempts to delete the Science department (department_id 21).
-- This may fail if any student record references this department.
-- The FOREIGN KEY constraint protects referential integrity.
-- An error is expected if dependent student records still exist.

DELETE FROM department
WHERE department_id = 21;


-- ==================================================
-- PART C: ALTERING TABLE STRUCTURE (DDL)
-- ==================================================

-- Exercise 5: Add a new column.
-- Adds phone_number to the student table.
-- VARCHAR(15) allows phone numbers of up to 15 characters.
-- Existing records will have NULL in this new column.

ALTER TABLE student
ADD COLUMN phone_number VARCHAR(15);


-- Exercise 6: Modify an existing column.
-- Increases the student_name column length from VARCHAR(60)
-- to VARCHAR(100), allowing longer student names.
-- NOT NULL ensures that the column cannot contain NULL values.

ALTER TABLE student
MODIFY COLUMN student_name VARCHAR(100) NOT NULL;


-- Exercise 7: Drop an existing column.
-- Removes the building column from the department table.
-- The column and its stored values will be permanently removed.

ALTER TABLE department
DROP COLUMN building;


-- ==================================================
-- PART D: QUERYING DATA
-- ==================================================

-- Exercise 8: Filtering using WHERE and AND.
-- Retrieves students who satisfy both conditions:
-- 1. Their age is greater than 20.
-- 2. They belong to department_id 1.
-- AND requires both conditions to be TRUE.

SELECT *
FROM student
WHERE age > 20
AND department_id = 1;


-- Exercise 9: Pattern matching using LIKE.
-- Finds students whose email addresses end with @gmail.com.
-- The percentage symbol (%) represents any sequence of characters.
-- This allows email addresses with different usernames to match.

SELECT *
FROM student
WHERE email LIKE '%@gmail.com';


-- Exercise 10: Sorting using ORDER BY.
-- Displays all student records ordered by admission date.
-- DESC sorts dates from newest to oldest.
-- ASC can be used for oldest to newest.

SELECT *
FROM student
ORDER BY admission_date DESC;


-- Exercise 11A: Aggregate function COUNT().
-- Counts the total number of records in the student table.
-- COUNT(*) counts all rows.
-- AS total_students assigns a meaningful column alias.

SELECT COUNT(*) AS total_students
FROM student;


-- Exercise 11B: Aggregate function AVG().
-- Calculates the average age of all students.
-- AVG() returns the average of non-NULL age values.

SELECT AVG(age) AS average_age
FROM student;


-- Exercise 12: Grouping using GROUP BY.
-- Groups student records according to department_id.
-- COUNT(*) calculates the number of students in each group.
-- The result displays each department and its student count.

SELECT department_id, COUNT(*) AS total_students
FROM student
GROUP BY department_id;


-- Exercise 13: Joining tables using INNER JOIN.
-- Retrieves student names, email addresses and department names.
-- INNER JOIN combines matching records from two tables.
-- The ON condition matches department_id in both tables.
-- Only students with a matching department are displayed.

SELECT
    student.student_name,
    student.email,
    department.department_name
FROM student
INNER JOIN department
ON student.department_id = department.department_id;


