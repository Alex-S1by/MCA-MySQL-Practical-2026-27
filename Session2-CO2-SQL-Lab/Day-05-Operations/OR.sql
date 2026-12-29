-- CO2 - Day 17
-- Activity 17: Using OR
-- Scenario: College Training and Placement Management System

USE college_db;

-- Q1. Students belonging to MCA or MBA
SELECT s.*, d.department_name
FROM student s
JOIN department d
ON s.department_id = d.department_id
WHERE d.department_name = 'MCA'
OR d.department_name = 'MBA';

-- Q2. Students from Kottayam or Idukki
SELECT * FROM student
WHERE city = 'Kottayam'
OR city = 'Idukki';

-- Q3. CGPA above 8.5 or semester 4
SELECT * FROM student
WHERE cgpa > 8.5
OR semester = 4;

-- Q4. Registered or Completed registrations
SELECT * FROM registrations
WHERE status = 'Registered'
OR status = 'Completed';