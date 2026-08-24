-- ============================================================
-- DAY 30: CLAUSES & OPERATORS
-- ============================================================

CREATE DATABASE university;

USE university;

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(100),
    Department VARCHAR(50),
    Email VARCHAR(100),
    Course VARCHAR(50),
    GPA DECIMAL(3,2)
);

INSERT INTO Students
    (StudentID, StudentName, Department, Email, Course, GPA)
VALUES
    (1, 'Arun', 'Computer Science', 'arun@email.com', 'Python', 8.50),
    (2, 'Priya', 'Computer Science', NULL, 'SQL', 7.80),
    (3, 'Kumar', 'Commerce', 'kumar@email.com', 'Excel', 6.90),
    (4, 'Divya', 'Computer Science', 'divya@email.com', 'SQL', 9.10),
    (5, 'Ravi', 'Commerce', NULL, 'Python', 5.80),
    (6, 'Meena', 'Information Technology', 'meena@email.com', 'Power BI', 8.20);


-- SQL Question 1: DISTINCT & WHERE
-- Task: Return unique department names.

SELECT DISTINCT Department
FROM Students;


-- SQL Question 2: IS NULL & NOT NULL
-- Students without email.
SELECT *
FROM Students
WHERE Email IS NULL;

-- Students with email.
SELECT *
FROM Students
WHERE Email IS NOT NULL;


-- SQL Question 3: IN, BETWEEN, NOT BETWEEN

-- Students enrolled in specific courses.
SELECT *
FROM Students
WHERE Course IN ('SQL', 'Python');

-- Students with GPA between 7.00 and 9.00.
SELECT *
FROM Students
WHERE GPA BETWEEN 7.00 AND 9.00;

-- Students whose GPA is not between 7.00 and 9.00.
SELECT *
FROM Students
WHERE GPA NOT BETWEEN 7.00 AND 9.00;
