-- ============================================================
-- DAY 33: FUNCTIONS
-- ============================================================

CREATE DATABASE Emp;

USE Emp;

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Department VARCHAR(50),
    JoiningDate DATE
);

INSERT INTO Employees VALUES
    (1, 'arun', 'kumar', 'IT', '2022-06-15'),
    (2, 'PRIYA', 'SHARMA', 'HR', '2021-04-10'),
    (3, 'Kumar', 'RAJ', 'Finance', '2023-01-20');


-- SQL Question 1: String Functions

SELECT
    FirstName,
    UPPER(FirstName) AS Upper_Name,
    LOWER(LastName) AS Lower_LastName,
    SUBSTRING(FirstName, 1, 3) AS First_Three_Characters,
    CONCAT(FirstName, ' ', LastName) AS Full_Name
FROM Employees;


-- SQL Question 2: Date Functions
-- Calculate employee tenure in years.

SELECT
    EmployeeID,
    FirstName,
    JoiningDate,
    YEAR(JoiningDate) AS Joining_Year,
    DATEDIFF(CURDATE(), JoiningDate) AS Tenure_Days,
    TIMESTAMPDIFF(YEAR, JoiningDate, CURDATE()) AS Tenure_Years,
    NOW() AS Current_Date_Time
FROM Employees;


-- SQL Question 3: User-defined Function
-- Create a reusable function combining FirstName + LastName.

DELIMITER $$

DROP FUNCTION IF EXISTS GetFullName$$

CREATE FUNCTION GetFullName(
    p_FirstName VARCHAR(50),
    p_LastName VARCHAR(50)
)
RETURNS VARCHAR(101)
DETERMINISTIC
BEGIN
    RETURN CONCAT(p_FirstName, ' ', p_LastName);
END$$

DELIMITER ;

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50)
);

INSERT INTO Students VALUES
    (1, 'Arun', 'Kumar'),
    (2, 'Priya', 'Sharma');

SELECT
    StudentID,
    GetFullName(FirstName, LastName) AS Full_Name
FROM Students;
