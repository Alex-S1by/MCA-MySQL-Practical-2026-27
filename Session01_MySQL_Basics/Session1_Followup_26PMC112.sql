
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


INSERT INTO department (department_name, building)
VALUES
('Science', 'Block C'),
('Arts', 'Block D');


-- Exercise 2: Insert student records.


INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Priya Sharma', 'priya@gmail.com', 19, '2026-06-15', 17),
('Rahul Nair', 'rahul@gmail.com', 22, '2025-06-01', 18),
('Meera Joseph', 'meera@gmail.com', 20, '2026-07-10', 17),
('Amit Singh', 'amit@gmail.com', 18, '2026-06-20', 21);


-- Exercise 3: Insert course records.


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


UPDATE student
SET department_id = 18
WHERE student_id = 1;


-- Exercise 2: Update multiple course records.


UPDATE course
SET course_fee = course_fee * 1.10;


-- Exercise 3: Delete a single student record.

DELETE FROM student
WHERE student_name = 'Amit Singh';


-- Exercise 4: Safe delete practice.


DELETE FROM department
WHERE department_id = 21;


-- ==================================================
-- PART C: ALTERING TABLE STRUCTURE (DDL)
-- ==================================================

-- Exercise 5: Add a new column.

ALTER TABLE student
ADD COLUMN phone_number VARCHAR(15);


-- Exercise 6: Modify an existing column.


ALTER TABLE student
MODIFY COLUMN student_name VARCHAR(100) NOT NULL;


-- Exercise 7: Drop an existing column.


ALTER TABLE department
DROP COLUMN building;


-- ==================================================
-- PART D: QUERYING DATA
-- ==================================================

-- Exercise 8: Filtering using WHERE and AND.


SELECT *
FROM student
WHERE age > 20
AND department_id = 1;


-- Exercise 9: Pattern matching using LIKE.


SELECT *
FROM student
WHERE email LIKE '%@gmail.com';


-- Exercise 10: Sorting using ORDER BY.


SELECT *
FROM student
ORDER BY admission_date DESC;


-- Exercise 11A: Aggregate function COUNT().


SELECT COUNT(*) AS total_students
FROM student;


-- Exercise 11B: Aggregate function AVG().


SELECT AVG(age) AS average_age
FROM student;


-- Exercise 12: Grouping using GROUP BY.


SELECT department_id, COUNT(*) AS total_students
FROM student
GROUP BY department_id;


-- Exercise 13: Joining tables using INNER JOIN.


SELECT
    student.student_name,
    student.email,
    department.department_name
FROM student
INNER JOIN department
ON student.department_id = department.department_id;


