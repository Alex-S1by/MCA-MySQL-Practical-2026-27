-- Select the existing database
USE college_db;

-- Add the additional student details required for CO2
ALTER TABLE student
ADD COLUMN gender VARCHAR(10),
ADD COLUMN semester INT,
ADD COLUMN cgpa DECIMAL(3,2),
ADD COLUMN city VARCHAR(50);

-- Add trainer information to the existing course table
ALTER TABLE course
ADD COLUMN trainer VARCHAR(100);