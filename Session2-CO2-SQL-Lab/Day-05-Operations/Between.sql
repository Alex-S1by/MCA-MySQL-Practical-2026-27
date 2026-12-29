-- CO2 - Day 11
-- Activity 11: Using BETWEEN
-- Scenario: College Training and Placement Management System

USE college_db;

-- Q1. CGPA between 7.0 and 8.5
SELECT * FROM student
WHERE cgpa BETWEEN 7.0 AND 8.5;

-- Q2. CGPA between 6.0 and 7.5
SELECT * FROM student
WHERE cgpa BETWEEN 6.0 AND 7.5;

-- Q3. Course fee between 3000 and 8000
SELECT * FROM course
WHERE course_fee BETWEEN 3000 AND 8000;

-- Q4. Registration score between 60 and 80
SELECT * FROM registrations
WHERE score BETWEEN 60 AND 80;

-- Q5. Semester between 2 and 4
SELECT * FROM student
WHERE semester BETWEEN 2 AND 4;