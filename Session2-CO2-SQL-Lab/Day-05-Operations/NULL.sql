-- CO2 - Day 15
-- Activity 15: Using IS NULL and IS NOT NULL
-- Scenario: College Training and Placement Management System

USE college_db;

-- Prepare a sample NULL city if required
UPDATE student
SET city = NULL
WHERE email = 'neha@gmail.com';

-- Q1. Students whose city is NULL
SELECT * FROM student
WHERE city IS NULL;

-- Q2. Students whose city is NOT NULL
SELECT * FROM student
WHERE city IS NOT NULL;

-- Q3. Registrations whose score is NULL
SELECT * FROM registrations
WHERE score IS NULL;

-- Q4. Registrations whose score is NOT NULL
SELECT * FROM registrations
WHERE score IS NOT NULL;

-- Q5. Students whose CGPA is NULL
SELECT * FROM student
WHERE cgpa IS NULL;