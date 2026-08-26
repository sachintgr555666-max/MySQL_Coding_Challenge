-- ============================================================
-- DAY 32: JOINS & UNION
-- ==================================

CREATE DATABASE school_std;

USE school_std;

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(100)
);

CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100)
);

CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT
);

INSERT INTO Students VALUES
    (1, 'Arun'),
    (2, 'Priya'),
    (3, 'Kumar'),
    (4, 'Divya');

INSERT INTO Courses VALUES
    (101, 'SQL'),
    (102, 'Python'),
    (103, 'Power BI');

INSERT INTO Enrollments VALUES
    (1, 1, 101),
    (2, 2, 102),
    (3, 3, 103);


-- SQL Question 1: INNER JOIN
-- Task: Show students with their enrolled course names.

SELECT
    s.StudentID,
    s.StudentName,
    c.CourseName
FROM Students AS s
INNER JOIN Enrollments AS e
    ON s.StudentID = e.StudentID
INNER JOIN Courses AS c
    ON e.CourseID = c.CourseID;


-- SQL Question 2: LEFT & RIGHT JOIN
-- LEFT JOIN: show all students, including students without enrollment.

SELECT
    s.StudentID,
    s.StudentName,
    e.CourseID
FROM Students AS s
LEFT JOIN Enrollments AS e
    ON s.StudentID = e.StudentID;

-- RIGHT JOIN: show all enrollments, including unmatched student records.

SELECT
    s.StudentID,
    s.StudentName,
    e.CourseID
FROM Students AS s
RIGHT JOIN Enrollments AS e
    ON s.StudentID = e.StudentID;


-- SQL Question 3: UNION vs UNION ALL

CREATE TABLE Current_Employees (
    EmployeeName VARCHAR(100)
);

CREATE TABLE Past_Employees (
    EmployeeName VARCHAR(100)
);

INSERT INTO Current_Employees VALUES
    ('Arun'),
    ('Priya'),
    ('Kumar');

INSERT INTO Past_Employees VALUES
    ('Priya'),
    ('Kumar'),
    ('Divya');

-- UNION removes duplicates.
SELECT EmployeeName FROM Current_Employees
UNION
SELECT EmployeeName FROM Past_Employees;

-- UNION ALL keeps duplicates.
SELECT EmployeeName FROM Current_Employees
UNION ALL
SELECT EmployeeName FROM Past_Employees;
