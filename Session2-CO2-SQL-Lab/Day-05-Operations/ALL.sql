-- CO2 - Day 13
-- Activity 13: Using ALL with Subquery
-- Scenario: College Training and Placement Management System

USE college_db;

-- Q1. Students having CGPA greater than
-- every student in the BCA department

SELECT * FROM student
WHERE cgpa > ALL (
    SELECT s.cgpa
    FROM student s
    JOIN department d
    ON s.department_id = d.department_id
    WHERE d.department_name = 'BCA'
    AND s.cgpa IS NOT NULL
);

-- Q2. Registrations having score greater than
-- every score in a particular course

SELECT * FROM registrations
WHERE score > ALL (
    SELECT score
    FROM registrations
    WHERE course_id = 2
    AND score IS NOT NULL
)
AND score IS NOT NULL;

-- Q3. Courses having fees greater than all
-- courses conducted by a particular trainer

SELECT * FROM course
WHERE course_fee > ALL (
    SELECT course_fee
    FROM course
    WHERE trainer = 'Rahul Menon'
    AND course_fee IS NOT NULL
);