-- ============================================================
-- DAY 29: CONSTRAINTS
-- ============================================================
-- SQL Question 1: PRIMARY KEY & FOREIGN KEY
-- Task: BookID is the primary key in Books and a foreign key
-- in Orders referencing Books(BookID).

CREATE DATABASE online_bookstore;

USE online_bookstore;

CREATE TABLE Books (
    BookID INT PRIMARY KEY,
    BookName VARCHAR(100),
    ISBN VARCHAR(20)
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    BookID INT,
    Quantity INT,
    CONSTRAINT fk_orders_books
        FOREIGN KEY (BookID) REFERENCES Books(BookID)
);

SHOW CREATE TABLE Books;
SHOW CREATE TABLE Orders;


-- SQL Question 2: UNIQUE Constraint
-- Task: ISBN must be unique.

ALTER TABLE Books
ADD CONSTRAINT uq_books_isbn UNIQUE (ISBN);

SHOW CREATE TABLE Books;


-- Test the constraints
INSERT INTO Books (BookID, BookName, ISBN)
VALUES
    (1, 'SQL Basics', 'ISBN001'),
    (2, 'Data Analytics', 'ISBN002');

INSERT INTO Orders (OrderID, BookID, Quantity)
VALUES
    (101, 1, 2),
    (102, 2, 1);

SELECT * FROM Books;
SELECT * FROM Orders;


-- SQL Question 3: DELETE vs TRUNCATE
-- DELETE with WHERE removes selected rows.
DELETE FROM Orders
WHERE OrderID = 101;

SELECT * FROM Orders;

-- TRUNCATE removes all rows but keeps the table structure.
TRUNCATE TABLE Orders;

SELECT * FROM Orders;
