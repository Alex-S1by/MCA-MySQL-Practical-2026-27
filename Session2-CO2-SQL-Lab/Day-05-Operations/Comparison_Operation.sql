-- CO2 - Day 10
-- Activity 10: Comparison Operators
-- Scenario: College Training and Placement Management System

USE college_db;

-- Q1. CGPA greater than 8.0
SELECT * FROM student
WHERE cgpa > 8.0;

-- Q2. CGPA less than 6.0
SELECT * FROM student
WHERE cgpa < 6.0;

-- Q3. CGPA equal to 8.5
SELECT * FROM student
WHERE cgpa = 8.5;

-- Q4. CGPA not equal to 7.0
SELECT * FROM student
WHERE cgpa <> 7.0;

-- Q5. CGPA greater than or equal to 7.0
SELECT * FROM student
WHERE cgpa >= 7.0;

-- Q6. CGPA less than or equal to 6.5
SELECT * FROM student
WHERE cgpa <= 6.5;

-- Q7. Course fee greater than 5000
SELECT * FROM course
WHERE course_fee > 5000;

-- Q8. Registration score less than 50
SELECT * FROM registrations
WHERE score < 50;