-- ============================================================
-- DAY 35: TRIGGERS & TRANSACTIONS
-- ============================================================

CREATE DATABASE Ord;

USE Ord;

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    ProductName VARCHAR(100),
    Amount DECIMAL(10,2)
);

CREATE TABLE Order_History (
    HistoryID INT AUTO_INCREMENT PRIMARY KEY,
    OrderID INT,
    CustomerName VARCHAR(100),
    ProductName VARCHAR(100),
    Amount DECIMAL(10,2),
    DeletedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO Orders VALUES
    (1, 'Arun', 'Laptop', 75000.00),
    (2, 'Priya', 'Phone', 45000.00),
    (3, 'Kumar', 'Monitor', 25000.00);


-- SQL Question 1: Trigger
-- Task: Log every deletion from Orders into Order_History.

DELIMITER $$

CREATE TRIGGER trg_orders_after_delete
AFTER DELETE ON Orders
FOR EACH ROW
BEGIN
    INSERT INTO Order_History
        (OrderID, CustomerName, ProductName, Amount)
    VALUES
        (OLD.OrderID, OLD.CustomerName, OLD.ProductName, OLD.Amount);
END$$

DELIMITER ;

-- Test the trigger.
DELETE FROM Orders
WHERE OrderID = 2;

SELECT * FROM Orders;
SELECT * FROM Order_History;


-- SQL Question 2: DCL Commands
-- Task: Demonstrate GRANT and REVOKE.
--
-- NOTE:
-- These statements require an account with permission to manage users.
-- Replace 'junior_analyst'@'localhost' with your actual MySQL user
-- if needed.

-- GRANT SELECT ON your_database.* TO 'junior_analyst'@'localhost';
-- REVOKE SELECT ON your_database.* FROM 'junior_analyst'@'localhost';

-- Example:
-- GRANT SELECT ON your_database.Orders TO 'junior_analyst'@'localhost';
-- REVOKE SELECT ON your_database.Orders FROM 'junior_analyst'@'localhost';


-- SQL Question 3: TCL Commands
-- Task: Demonstrate COMMIT, ROLLBACK and SAVEPOINT.

START TRANSACTION;

INSERT INTO Orders
    (OrderID, CustomerName, ProductName, Amount)
VALUES
    (4, 'Divya', 'Keyboard', 3000.00);

SAVEPOINT order_savepoint;

INSERT INTO Orders
    (OrderID, CustomerName, ProductName, Amount)
VALUES
    (5, 'Meena', 'Mouse', 1500.00);

-- Undo only the changes after the savepoint.
ROLLBACK TO SAVEPOINT order_savepoint;

-- Keep the remaining transaction changes.
COMMIT;

SELECT * FROM Orders;
