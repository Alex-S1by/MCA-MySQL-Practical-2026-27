
-- CO2 - Day 03
-- Activity 3: Deleting Records

USE placement_db;

-- Q1. Delete registration with RegistrationID 311
DELETE FROM Registrations
WHERE RegistrationID = 311;

-- Verify
SELECT * FROM Registrations
WHERE RegistrationID = 311;


-- Q2. Delete all cancelled registrations
DELETE FROM Registrations
WHERE Status = 'Cancelled';

-- Verify
SELECT * FROM Registrations
WHERE Status = 'Cancelled';


-- Q3. Delete registrations belonging to programme 204
DELETE FROM Registrations
WHERE ProgramID = 204;

-- Verify
SELECT * FROM Registrations
WHERE ProgramID = 204;


-- Q4. Attempt to delete student 101
-- This student may still have associated registrations.
-- MySQL will reject the deletion if matching child records exist.

DELETE FROM Students
WHERE StudentID = 101;

-- Verify student record
SELECT * FROM Students
WHERE StudentID = 101;

-- Check associated registrations
SELECT * FROM Registrations
WHERE StudentID = 101;
