-- CO2 - Day 08
-- Activity 8: Arithmetic Operators
-- Scenario: College Training and Placement Management System

USE college_db;

-- Q1. Add 500 administrative charge
SELECT course_name, course_fee,
       course_fee + 500 AS total_fee
FROM course;

-- Q2. Increase fee by 10%
SELECT course_name, course_fee,
       course_fee * 1.10 AS increased_fee
FROM course;

-- Q3. Apply 15% discount
SELECT course_name, course_fee,
       course_fee * 0.85 AS discounted_fee
FROM course;

-- Q4. Calculate percentage-equivalent indicator
SELECT student_name, cgpa,
       cgpa * 10 AS percentage
FROM student;

-- Q5. Calculate difference from CGPA 8.0
SELECT student_name, cgpa,
       cgpa - 8.0 AS difference
FROM student;

-- Q6. Add five bonus marks
SELECT registration_id, score,
       score + 5 AS bonus_score
FROM registrations;

-- Q7. Deduct 1000 advance payment
SELECT course_name, course_fee,
       course_fee - 1000 AS remaining_fee
FROM course;