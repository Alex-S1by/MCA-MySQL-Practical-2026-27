-- CO2 - Day 16
-- Activity 16: Using AND
-- Scenario: College Training and Placement Management System

USE college_db;

-- Q1. MCA students with CGPA greater than 7.5
SELECT s.*, d.department_name
FROM student s
JOIN department d
ON s.department_id = d.department_id
WHERE s.cgpa > 7.5
AND d.department_name = 'MCA';

-- Q2. Semester 2 students with CGPA above 8.0
SELECT * FROM student
WHERE cgpa > 8.0
AND semester = 2;

-- Q3. Kottayam students with CGPA above 7.0
SELECT * FROM student
WHERE city = 'Kottayam'
AND cgpa > 7.0;

-- Q4. Completed registrations with score above 70
SELECT * FROM registrations
WHERE status = 'Completed'
AND score > 70;