USE college_db;

DESCRIBE student;
DESCRIBE department;
DESCRIBE course;

SHOW CREATE TABLE course;

-- Create a normal index on the student_name column.
CREATE INDEX idx_student_name
ON student(student_name);

-- Display all indexes created on the student table.
SHOW INDEX FROM student;


-- Create a unique index on course_code.
CREATE UNIQUE INDEX idx_course_code
ON course(course_code);

-- Verify the index.
SHOW INDEX FROM course;

-- Create a composite index using department_id and status.
CREATE INDEX idx_dept_status
ON student(department_id, status);

-- Display the student table indexes.
SHOW INDEX FROM student;