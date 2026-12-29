-- CO2 - Day 12
-- Activity 12: Using IN
-- Scenario: College Training and Placement Management System

USE college_db;

-- Q1. Students belonging to MCA, MBA or BCA
SELECT s.*, d.department_name
FROM student s
JOIN department d
ON s.department_id = d.department_id
WHERE d.department_name IN ('MCA', 'MBA', 'BCA');

-- Q2. Students from Kottayam, Idukki or Ernakulam
SELECT * FROM student
WHERE city IN ('Kottayam', 'Idukki', 'Ernakulam');

-- Q3. Registered or Completed registrations
SELECT * FROM registrations
WHERE status IN ('Registered', 'Completed');

-- Q4. Courses conducted by specified trainers
SELECT * FROM course
WHERE trainer IN ('John Mathew', 'Anu Thomas');

-- Q5. Students belonging to semesters 2, 3 or 4
SELECT * FROM student
WHERE semester IN (2, 3, 4);