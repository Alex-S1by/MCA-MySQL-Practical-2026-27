-- CO2 - Day 18
-- Activity 18: Using NOT
-- Scenario: College Training and Placement Management System

USE college_db;

-- Q1. Students not belonging to MCA
SELECT s.*, d.department_name
FROM student s
JOIN department d
ON s.department_id = d.department_id
WHERE NOT (d.department_name = 'MCA');

-- Q2. Registrations that are not cancelled
SELECT * FROM registrations
WHERE NOT (status = 'Cancelled');

-- Q3. CGPA not between 6.0 and 8.0
SELECT * FROM student
WHERE cgpa NOT BETWEEN 6.0 AND 8.0;

-- Q4. Students not from Kottayam or Idukki
SELECT * FROM student
WHERE city NOT IN ('Kottayam', 'Idukki');

-- Q5. Course fee not between 3000 and 8000
SELECT * FROM course
WHERE course_fee NOT BETWEEN 3000 AND 8000;