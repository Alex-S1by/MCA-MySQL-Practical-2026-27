
-- ==================================================
-- CITYCARE HOSPITAL DATABASE
-- Course  : MySQL Practical
-- Session : 01
-- ==================================================

-- STEP 1: CREATE DATABASE

CREATE DATABASE citycare_db;

USE citycare_db;


-- STEP 2: CREATE DEPARTMENT TABLE

CREATE TABLE department (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    floor_number INT NOT NULL
);


-- STEP 3: CREATE DOCTOR TABLE

CREATE TABLE doctor (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    medical_reg_no VARCHAR(30) NOT NULL UNIQUE,
    full_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    department_id INT NOT NULL,

    FOREIGN KEY (department_id)
    REFERENCES department(department_id)
);


-- STEP 4: CREATE PATIENT TABLE

CREATE TABLE patient (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE NOT NULL,
    phone_number VARCHAR(15) NOT NULL UNIQUE,
    blood_group VARCHAR(3) NOT NULL,

    CHECK (
        blood_group IN (
            'A+', 'A-', 'B+', 'B-',
            'AB+', 'AB-', 'O+', 'O-'
        )
    )
);


-- STEP 5: CREATE APPOINTMENT TABLE


select * from department;
CREATE TABLE appointment (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    appointment_datetime DATETIME NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Scheduled',
    doctor_id INT NOT NULL,
    patient_id INT NOT NULL,

    FOREIGN KEY (doctor_id)
    REFERENCES doctor(doctor_id),

    FOREIGN KEY (patient_id)
    REFERENCES patient(patient_id),

    CHECK (
        status IN ('Scheduled', 'Completed', 'Cancelled')
    )
);


-- STEP 6: VERIFY TABLES

SHOW TABLES;

DESCRIBE department;
DESCRIBE doctor;
DESCRIBE patient;
DESCRIBE appointment;


-- STEP 7: INSERT DEPARTMENT RECORDS

/*INSERT INTO department (department_name, floor_number)
VALUES
('Cardiology', 2),
('Pediatrics', 3);
*/


-- STEP 8: INSERT DOCTOR RECORDS
/*
INSERT INTO doctor
(medical_reg_no, full_name, specialization, email, department_id)
VALUES
('MED1001', 'Dr. Arun Kumar', 'Cardiologist',
 'arun@citycare.com', 1),

('MED1002', 'Dr. Meera Thomas', 'Pediatrician',
 'meera@citycare.com', 2);
*/




-- STEP 9: INSERT PATIENT RECORDS

INSERT INTO patient
(full_name, date_of_birth, phone_number, blood_group)
VALUES
('Rahul Nair', '2000-05-15', '9876543210', 'O+'),

('Anjali Joseph', '1998-09-20', '9876543211', 'A+');


-- STEP 10: INSERT APPOINTMENT RECORDS

INSERT INTO appointment
(appointment_datetime, doctor_id, patient_id)
VALUES
('2026-12-10 10:00:00', 1, 1);

INSERT INTO appointment
(appointment_datetime, status, doctor_id, patient_id)
VALUES
('2026-12-11 11:30:00', 'Completed', 2, 2);


-- STEP 11: DISPLAY ALL RECORDS

SELECT * FROM department;
SELECT * FROM doctor;
SELECT * FROM patient;
SELECT * FROM appointment;


-- STEP 12: TEST CONSTRAINTS

-- TEST 1: Invalid department ID
-- Expected: Foreign key constraint error

INSERT INTO doctor
(medical_reg_no, full_name, specialization, email, department_id)
VALUES
('MED1003', 'Dr. John', 'Surgeon',
 'john@citycare.com', 99);


-- TEST 2: Invalid blood group
-- Expected: CHECK constraint error

INSERT INTO patient
(full_name, date_of_birth, phone_number, blood_group)
VALUES
('Test Patient', '2001-01-10', '9876543212', 'C+');


-- TEST 3: Duplicate phone number
-- Expected: UNIQUE constraint error

INSERT INTO patient
(full_name, date_of_birth, phone_number, blood_group)
VALUES
('Test Patient 1', '2000-01-01', '9876543215', 'B+');

INSERT INTO patient
(full_name, date_of_birth, phone_number, blood_group)
VALUES
('Test Patient 2', '2001-02-02', '9876543215', 'A-');


-- TEST 4: Doctor without name
-- Expected: NOT NULL constraint error

INSERT INTO doctor
(medical_reg_no, specialization, email, department_id)
VALUES
('MED1004', 'Surgeon', 'surgeon@citycare.com', 1);



