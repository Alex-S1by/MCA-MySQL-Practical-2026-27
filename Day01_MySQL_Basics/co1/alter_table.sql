-- Add a phone column to the student table.
ALTER TABLE student
ADD COLUMN phone VARCHAR(15);

-- Verify the new column.
DESCRIBE student;


-- Increase the phone column size to 20 characters.
-- Place it immediately after the email column.
ALTER TABLE student
MODIFY COLUMN phone VARCHAR(20)
AFTER email;

-- Verify the column size and position.
DESCRIBE student;

--change phone to mobile-number
ALTER TABLE student
CHANGE COLUMN phone mobile_number VARCHAR(20);
-- Verify the name.
DESCRIBE student;


-- Ensure that student age does not exceed 60.
ALTER TABLE student
ADD CONSTRAINT chk_age_max
CHECK (age <= 60);


-- Attempt to insert a student aged 65 and the output is error.
-- Replace 1 with an existing department ID if necessary.
INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Test Student', 'test65@gmail.com', 65, '2026-12-11', 1);


-- Restore the building column if it was previously dropped.
ALTER TABLE department
ADD COLUMN building VARCHAR(50);

-- Set Main Block as the default building.
ALTER TABLE department
ALTER COLUMN building SET DEFAULT 'Main Block';

-- Insert a department without specifying building.
INSERT INTO department (department_name)
VALUES ('Mathematics');

-- Check the inserted department.
SELECT *
FROM department
WHERE department_name = 'Mathematics';


-- Remove the mobile_number column.
ALTER TABLE student
DROP COLUMN mobile_number;

-- Verify the table structure.
DESCRIBE student;


-- Rename course to course_master.
ALTER TABLE course
RENAME TO course_master;

-- Verify the table name.
SHOW TABLES;

-- Rename it back to course.
ALTER TABLE course_master
RENAME TO course;

-- Verify the final table name.
SHOW TABLES;