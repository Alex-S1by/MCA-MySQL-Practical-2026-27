-- CO2 - Day 14
-- Activity 14: Using LIKE
-- Scenario: College Training and Placement Management System

USE college_db;

-- Q1. Student names beginning with A
SELECT * FROM student
WHERE student_name LIKE 'A%';

-- Q2. Student names ending with a
SELECT * FROM student
WHERE student_name LIKE '%a';

-- Q3. Student names containing an
SELECT * FROM student
WHERE student_name LIKE '%an%';

-- Q4. Student names having a as second character
SELECT * FROM student
WHERE student_name LIKE '_a%';

-- Q5. Courses containing the word Java
SELECT * FROM course
WHERE course_name LIKE '%Java%';

-- Q6. Student names containing exactly five characters
SELECT * FROM student
WHERE student_name LIKE '_____';