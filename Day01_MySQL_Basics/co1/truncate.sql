-- Create a new table using the department table's data.
CREATE TABLE department_copy AS
SELECT *
FROM department;

-- Insert three sample records into the copied table.
-- The department_id values are supplied manually.
INSERT INTO department_copy
(department_id, department_name, building)
VALUES
(101, 'Computer Science', 'Block A'),
(102, 'Commerce', 'Block B'),
(103, 'English', 'Block C');

-- Display the copied records.
SELECT *
FROM department_copy;

-- Remove all records from the copied table.
TRUNCATE TABLE department_copy;

-- Confirm that the table contains zero rows.
SELECT COUNT(*) AS total_records
FROM department_copy;