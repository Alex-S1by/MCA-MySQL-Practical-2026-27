
-- CO2 - Day 01
-- Activity 1: Inserting Records
-- Scenario: College Training and Placement Management System

USE college_db;

INSERT INTO student
(student_name, email, age, admission_date, status,
 department_id, gender, semester, cgpa, city)
VALUES
('Anand Kumar', 'anand@gmail.com', 22, '2026-06-01', 'Active', 17, 'Male', 2, 8.50, 'Kottayam'),
('Anjali Thomas', 'anjali@gmail.com', 21, '2026-06-03', 'Active', 18, 'Female', 2, 9.10, 'Ernakulam'),
('Sneha Roy', 'sneha@gmail.com', 21, '2026-06-06', 'Active', 17, 'Female', 2, 9.30, 'Kochi'),
('Akhil Das', 'akhil@gmail.com', 23, '2026-06-07', 'Active', 22, 'Male', 4, 7.20, 'Kottayam'),
('Diya Mathew', 'diya@gmail.com', 22, '2026-06-08', 'Active', 18, 'Female', 3, 8.70, 'Ernakulam'),
('Vishnu S', 'vishnu@gmail.com', 24, '2026-06-09', 'Active', 23, 'Male', 2, 5.90, 'Idukki'),
('Neha Paul', 'neha@gmail.com', 21, '2026-06-10', 'Active', 17, 'Female', 4, 7.50, 'Kochi');



INSERT INTO course
(course_name, course_code, duration, course_fee, status, trainer)
VALUES
('Python Programming', 'TR101', 3, 5000.00, 'Active', 'John Mathew'),
('Java Programming', 'TR102', 4, 6500.00, 'Active', 'Anu Thomas'),
('Web Development', 'TR103', 3, 4500.00, 'Active', 'Rahul Menon'),
('Data Analytics', 'TR104', 5, 8000.00, 'Active', 'John Mathew');



CREATE TABLE registrations
(
    registration_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    registration_date DATE NOT NULL,
    status VARCHAR(20) DEFAULT 'Registered',
    score DECIMAL(5,2),

    FOREIGN KEY (student_id)
        REFERENCES student(student_id),

    FOREIGN KEY (course_id)
        REFERENCES course(course_id)
);

INSERT INTO registrations
(student_id, course_id, registration_date, status, score)
VALUES
(54, 1, '2026-07-01', 'Registered', 85),
(55, 2, '2026-07-02', 'Completed', 90),
(56, 3, '2026-07-03', 'Registered', NULL),
(57, 4, '2026-07-04', 'Completed', 78),
(58, 1, '2026-07-05', 'Cancelled', NULL),
(59, 2, '2026-07-06', 'Completed', 88),
(60, 3, '2026-07-07', 'Registered', NULL),
(61, 4, '2026-07-08', 'Completed', 82),
(62, 1, '2026-07-09', 'Registered', NULL),
(63, 2, '2026-07-10', 'Completed', 75),
(54, 3, '2026-07-11', 'Registered', NULL),
(57, 1, '2026-07-12', 'Cancelled', NULL);



CREATE TABLE scholarship_students
(
    student_id INT NOT NULL,
    student_name VARCHAR(100) NOT NULL,
    department VARCHAR(50),
    cgpa DECIMAL(3,2),

    PRIMARY KEY (student_id),

    CONSTRAINT fk_scholarship_student
    FOREIGN KEY (student_id)
    REFERENCES college_db.student(student_id)
) ;