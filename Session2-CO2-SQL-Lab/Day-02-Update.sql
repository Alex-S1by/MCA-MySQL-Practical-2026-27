
-- CO2 - Day 02
-- Activity 2: Updating Existing Records

USE placement_db;

-- Q1. Change the city of student 101
UPDATE Students
SET City = 'Ernakulam'
WHERE StudentID = 101;

-- Verify
SELECT * FROM Students WHERE StudentID = 101;


-- Q2. Update CGPA of student 105
UPDATE Students
SET CGPA = 8.20
WHERE StudentID = 105;

-- Verify
SELECT * FROM Students WHERE StudentID = 105;


-- Q3. Increase the fee of programme 201 by 10%
UPDATE TrainingPrograms
SET Fee = Fee + (Fee * 0.10)
WHERE ProgramID = 201;

-- Verify
SELECT * FROM TrainingPrograms WHERE ProgramID = 201;


-- Q4. Change registration 302 from Registered to Completed
UPDATE Registrations
SET Status = 'Completed',
    Score = 82
WHERE RegistrationID = 302
AND Status = 'Registered';

-- Verify
SELECT * FROM Registrations WHERE RegistrationID = 302;


-- Q5. Update scores of students registered for programme 201
UPDATE Registrations
SET Score = Score + 5
WHERE ProgramID = 201
AND Score IS NOT NULL;

-- Verify
SELECT * FROM Registrations WHERE ProgramID = 201;


-- Q6. Update status of all registrations for programme 203
UPDATE Registrations
SET Status = 'Completed'
WHERE ProgramID = 203
AND Status = 'Registered';

-- Verify
SELECT * FROM Registrations WHERE ProgramID = 203;
