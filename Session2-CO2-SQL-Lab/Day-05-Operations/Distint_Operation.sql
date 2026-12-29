-- CO2 - Day 09
-- Activity 9: Using DISTINCT
-- Scenario: College Training and Placement Management System

USE college_db;

-- Q1. Display different departments
SELECT DISTINCT d.department_name
FROM student s
JOIN department d
ON s.department_id = d.department_id;

-- Q2. Display different cities
SELECT DISTINCT city
FROM student;

-- Q3. Display different registration statuses
SELECT DISTINCT status
FROM registrations;

-- Q4. Display different semesters
SELECT DISTINCT semester
FROM student;

-- Q5. Display unique department and city combinations
SELECT DISTINCT d.department_name, s.city
FROM student s
JOIN department d
ON s.department_id = d.department_id;

-- Q6. Display different registered training programmes
SELECT DISTINCT c.course_name
FROM course c
JOIN registrations r
ON c.course_id = r.course_id;