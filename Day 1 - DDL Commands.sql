-- ============================================================
-- DAY 1: DDL COMMANDS
-- ============================================================

-- SQL Question 1: CREATE TABLE
-- Task: Create a Patients table with PatientID, PatientName,
-- Age, Gender and AdmissionDate.

CREATE DATABASE City_Hospital;

USE City_Hospital;

CREATE TABLE Patients (
    PatientID INT PRIMARY KEY,
    PatientName VARCHAR(50),
    Age INT,
    Gender VARCHAR(20),
    AdmissionDate DATE
);

-- Check the table
SELECT * FROM Patients;


-- SQL Question 2: ALTER - Add Column
-- Task: Add DoctorAssigned VARCHAR(50).

ALTER TABLE Patients
ADD COLUMN DoctorAssigned VARCHAR(50);

SELECT * FROM Patients;


-- SQL Question 3: ALTER - Modify Column
-- Task: Change PatientName from VARCHAR(50) to VARCHAR(100).

ALTER TABLE Patients
MODIFY COLUMN PatientName VARCHAR(100);

SELECT * FROM Patients;


-- SQL Question 4: RENAME Table
-- Task: Rename Patients to Patient_Info.

RENAME TABLE Patients TO Patient_Info;

SHOW TABLES;


-- SQL Question 5: TRUNCATE vs DROP
-- Task: First demonstrate TRUNCATE, then DROP.

-- Add a sample row so TRUNCATE can be observed.
INSERT INTO Patient_Info
    (PatientID, PatientName, Age, Gender, AdmissionDate, DoctorAssigned)
VALUES
    (1, 'Arun Kumar', 30, 'Male', '2026-08-22', 'Dr. Ravi');

SELECT * FROM Patient_Info;

-- TRUNCATE removes all rows but keeps the table structure.
TRUNCATE TABLE Patient_Info;

SELECT * FROM Patient_Info;

-- DROP removes the table completely.
DROP TABLE Patient_Info;

SHOW TABLES;
