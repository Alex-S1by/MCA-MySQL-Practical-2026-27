/*
Purpose:
Insert two department records.
*/

INSERT INTO department
(department_name, building)
VALUES
('Computer Applications', 'Block A'),
('Commerce', 'Block B');

-- Display department records
SELECT * FROM department;

/*
Purpose:
Insert a student belonging to
Computer Applications department.
*/

INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
(
    'Arun Kumar',
    'arun@gmail.com',
    21,
    '2026-06-01',
    (
        SELECT department_id
        FROM department
        WHERE department_name = 'Computer Applications'
    )
);

-- Display student records
SELECT * FROM student;

/*
Purpose:
Insert sample course records.
*/

INSERT INTO course
(course_name, course_code, duration, course_fee)
VALUES
('Master of Computer Applications', 'MCA101', 2, 45000.00),
('Bachelor of Commerce', 'BCOM101', 3, 30000.00);

-- Display course records
SELECT * FROM course;
/*
-- Expected: Duplicate primary key error

INSERT INTO student
(student_id, student_name, email, age, admission_date, department_id)
VALUES
(1, 'Test Student', 'test1@gmail.com', 22, '2026-06-01', 1);



-- Expected: Student name cannot be NULL

INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
(NULL, 'test2@gmail.com', 22, '2026-06-01', 1);


-- Expected: Duplicate email error

INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Another Student', 'arun@gmail.com', 22, '2026-06-01', 1);

-- Expected: Age must be at least 18

INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Young Student', 'young@gmail.com', 15, '2026-06-01', 1);


-- Expected: Department ID 99 does not exist

INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Foreign Test', 'foreign@gmail.com', 22, '2026-06-01', 99);


*/