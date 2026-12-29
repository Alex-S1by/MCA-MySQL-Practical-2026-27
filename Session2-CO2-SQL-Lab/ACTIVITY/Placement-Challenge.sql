-- CO2 - Day 20
-- Activity 20: Consolidated Placement Challenge
-- Scenario: College Training and Placement Management System

USE college_db;

-- Q1. Display MCA and MBA students

SELECT s.*, d.department_name
FROM student s
JOIN department d
ON s.department_id = d.department_id
WHERE d.department_name IN ('MCA', 'MBA');


-- Q2. Identify students with CGPA above 8.0

SELECT * FROM student
WHERE cgpa > 8.0;


-- Q3. Students having CGPA higher than every BCA student

SELECT * FROM student
WHERE cgpa > ALL (
    SELECT s.cgpa
    FROM student s
    JOIN department d
    ON s.department_id = d.department_id
    WHERE d.department_name = 'BCA'
    AND s.cgpa IS NOT NULL
);


-- Q4. Students from Kottayam, Idukki and Ernakulam

SELECT * FROM student
WHERE city IN ('Kottayam', 'Idukki', 'Ernakulam');


-- Q5. Names starting with A and CGPA above 7.0

SELECT * FROM student
WHERE student_name LIKE 'A%'
AND cgpa > 7.0;


-- Q6. CGPA between 7.0 and 9.0 excluding Kottayam

SELECT * FROM student
WHERE cgpa BETWEEN 7.0 AND 9.0
AND city <> 'Kottayam';


-- Q7. Students who completed training with score above 75

SELECT s.student_id,
       s.student_name,
       c.course_name,
       r.score
FROM student s
JOIN registrations r
ON s.student_id = r.student_id
JOIN course c
ON r.course_id = c.course_id
WHERE r.status = 'Completed'
AND r.score > 75;


-- Q8. Students who have not received scores

SELECT DISTINCT s.student_id, s.student_name
FROM student s
JOIN registrations r
ON s.student_id = r.student_id
WHERE r.score IS NULL;


-- Q9. Calculate course fee after 10% discount

SELECT course_name,
       course_fee AS original_fee,
       course_fee * 0.10 AS discount,
       course_fee * 0.90 AS final_fee
FROM course;


-- Q10. Insert eligible scholarship students

INSERT INTO scholarship_students
(student_id, student_name, department, cgpa)
SELECT s.student_id,
       s.student_name,
       d.department_name,
       s.cgpa
FROM student s
JOIN department d
ON s.department_id = d.department_id
WHERE s.cgpa >= 8.0
AND s.student_id NOT IN (
    SELECT student_id
    FROM scholarship_students
);

SELECT * FROM scholarship_students;


-- Q11. Update selected registrations

UPDATE registrations
SET status = 'Completed'
WHERE registration_id IN (3, 7);

SELECT * FROM registrations
WHERE registration_id IN (3, 7);


-- Q12. Delete cancelled registrations

DELETE FROM registrations
WHERE status = 'Cancelled';

SELECT * FROM registrations;


-- Q13. Demonstrate COMMIT

START TRANSACTION;

UPDATE course
SET course_fee = course_fee + 500
WHERE course_id = 1;

COMMIT;

SELECT * FROM course
WHERE course_id = 1;


-- Q14. Demonstrate ROLLBACK

START TRANSACTION;

SELECT * FROM course
WHERE course_id = 2;

UPDATE course
SET course_fee = 25000
WHERE course_id = 2;

SELECT * FROM course
WHERE course_id = 2;

ROLLBACK;

SELECT * FROM course
WHERE course_id = 2;