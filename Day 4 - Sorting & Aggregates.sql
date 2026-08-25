-- ============================================================
-- DAY 31: SORTING & AGGREGATES
-- ============================================================

CREATE DATABASE e_commerse;

USE e_commerse;

CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Price DECIMAL(10,2)
);

INSERT INTO Products VALUES
    (1, 'Laptop', 75000.00),
    (2, 'Smartphone', 45000.00),
    (3, 'Monitor', 25000.00),
    (4, 'Tablet', 30000.00),
    (5, 'Keyboard', 3000.00);

-- SQL Question 1: ORDER BY & LIMIT
-- Task: Show the top 3 highest-priced products.

SELECT *
FROM Products
ORDER BY Price DESC
LIMIT 3;


-- SQL Question 2: Aggregate Functions

CREATE TABLE Sales (
    SaleID INT PRIMARY KEY,
    ProductID INT,
    Quantity INT,
    SaleAmount DECIMAL(10,2)
);

INSERT INTO Sales VALUES
    (1, 1, 2, 150000.00),
    (2, 2, 3, 135000.00),
    (3, 3, 2, 50000.00),
    (4, 4, 1, 30000.00),
    (5, 5, 5, 15000.00);

SELECT COUNT(*) AS Total_Sales
FROM Sales;

SELECT SUM(SaleAmount) AS Total_Sales_Amount
FROM Sales;

SELECT AVG(SaleAmount) AS Average_Sale_Amount
FROM Sales;

SELECT MAX(SaleAmount) AS Maximum_Sale_Amount
FROM Sales;

SELECT MIN(SaleAmount) AS Minimum_Sale_Amount
FROM Sales;


-- SQL Question 3: GROUP BY & HAVING
-- Task: Find departments with more than 10 employees.

CREATE TABLE Departments (
    EmployeeID INT PRIMARY KEY,
    Department VARCHAR(50)
);

-- 12 employees in IT, 5 in HR, 11 in Finance.
INSERT INTO Departments VALUES
    (1, 'IT'), (2, 'IT'), (3, 'IT'), (4, 'IT'), (5, 'IT'), (6, 'IT'),
    (7, 'IT'), (8, 'IT'), (9, 'IT'), (10, 'IT'), (11, 'IT'), (12, 'IT'),
    (13, 'HR'), (14, 'HR'), (15, 'HR'), (16, 'HR'), (17, 'HR'),
    (18, 'Finance'), (19, 'Finance'), (20, 'Finance'), (21, 'Finance'),
    (22, 'Finance'), (23, 'Finance'), (24, 'Finance'), (25, 'Finance'),
    (26, 'Finance'), (27, 'Finance'), (28, 'Finance');

SELECT Department, COUNT(*) AS Employee_Count
FROM Departments
GROUP BY Department
HAVING COUNT(*) > 10;
