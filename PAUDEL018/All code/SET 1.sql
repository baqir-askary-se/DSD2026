CREATE DATABASE IF NOT EXISTS DreamHome;
USE DreamHome;
-- Exercise 1.1
CREATE TABLE Staff (
    StaffID      VARCHAR(10) NOT NULL PRIMARY KEY,
    FirstName    VARCHAR(50) NOT NULL,
    LastName     VARCHAR(50) NOT NULL,
    Position     VARCHAR(30) NOT NULL,
    Salary       DECIMAL(10,2),
    DOB          DATE,
    DepartmentID INT
);
INSERT INTO Staff (StaffID, FirstName, LastName, Position, Salary, DOB)
VALUES ('S001', 'John', 'Smith', 'Manager', 45000.00, '1980-05-15');
SELECT * FROM Staff;

-- Exercise 1.2
INSERT INTO Staff (StaffID, FirstName, LastName, `Position`, Salary, DOB)
VALUES
    ('S002', 'Sarah',   'Johnson', 'Analyst',   32000.00, '1990-03-22'),
    ('S003', 'Suman',  'Gurung',   'Developer', 40000.00, '1985-11-02'),
    ('S004', 'Pooja',  'Tamang',   'Trainee',   18000.00, '1999-07-14'),
    ('S005', 'Bikash', 'Thapa',    'Analyst',   25000.00, '1988-01-30'),
    ('S006', 'Sabina', 'Maharjan', 'Developer', 42000.00, '1983-09-09');
SELECT StaffID, FirstName, LastName, `Position`, Salary
FROM Staff
ORDER BY StaffID;



-- Exercise 1.3
INSERT INTO Staff (StaffID, FirstName, LastName, `Position`, Salary, DOB)
VALUES ('S007', 'Peter', 'Miller', 'Developer', NULL, '1992-02-11');
SELECT StaffID, FirstName, LastName, `Position`, Salary
FROM Staff
WHERE StaffID = 'S007';



-- Exercise 1.4
INSERT INTO Staff (LastName, StaffID, FirstName, `Position`, Salary, DOB)
VALUES ('Thompson', 'S008', 'Jessica', 'Supervisor', 38000.00, '1991-06-20');
SELECT * FROM Staff WHERE StaffID = 'S008';




-- Exercise 1.5
CREATE TABLE HighEarners (
    StaffID    VARCHAR(10)   NOT NULL PRIMARY KEY,
    FirstName  VARCHAR(50)   NOT NULL,
    LastName   VARCHAR(50)   NOT NULL,
    Position   VARCHAR(30)   NOT NULL,
    Salary     DECIMAL(10,2) NOT NULL,
    DOB        DATE
);
INSERT INTO HighEarners (StaffID, FirstName, LastName, Position, Salary, DOB)
SELECT StaffID, FirstName, LastName, Position, Salary, DOB
FROM Staff
WHERE Salary >= 35000.00;
SELECT * FROM HighEarners ORDER BY Salary DESC;



-- Exercise 1.6
CREATE TABLE Product (
    ProductID   INT           NOT NULL PRIMARY KEY,
    ProductName VARCHAR(100)  NOT NULL,
    UnitPrice   DECIMAL(10,2) DEFAULT 0.00,
    StockQty    INT           DEFAULT 0,
    CreatedAt   TIMESTAMP     DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO Product (ProductID, ProductName)
VALUES (1, 'Notebook');
INSERT INTO Product (ProductID, ProductName, UnitPrice, StockQty)
VALUES (2, 'Pen', 1.50, 100);
INSERT INTO Product (ProductID, ProductName)
VALUES (3, 'Eraser');
SELECT * FROM Product ORDER BY ProductID;





-- Exercise 1.7
INSERT INTO Staff (StaffID, FirstName, LastName, `Position`, Salary, DOB)
SELECT 'S001', 'John', 'Smith', 'Manager', 45000.00, '1980-05-15'
WHERE NOT EXISTS (
    SELECT 1 FROM Staff WHERE StaffID = 'S001'
);
SELECT ROW_COUNT() AS rows_inserted_by_check;




-- Exercise 1.8
CREATE TABLE Department (
    DepartmentID   INT         NOT NULL PRIMARY KEY,
    DepartmentName VARCHAR(50) NOT NULL UNIQUE
);
INSERT INTO Department (DepartmentID, DepartmentName)
VALUES (1, 'IT');
ALTER TABLE Staff
    ADD CONSTRAINT fk_staff_department
    FOREIGN KEY (DepartmentID) REFERENCES Department (DepartmentID)
    ON DELETE RESTRICT
    ON UPDATE CASCADE;
INSERT INTO Staff (StaffID, FirstName, LastName, Position, Salary, DOB, DepartmentID)
VALUES ('S009', 'Sita', 'Sharma', 'Analyst', 36000.00, '1994-08-05', 1);
SELECT s.StaffID, s.FirstName, s.LastName, d.DepartmentName
FROM Staff AS s
JOIN Department AS d ON d.DepartmentID = s.DepartmentID;







-- Exercise 1.9
INSERT INTO Staff (StaffID, FirstName, LastName, `Position`, Salary, DOB)
SELECT 'S010', 'Rohan', 'Adhikari', 'Developer', 41000.00, '1995-04-12'
WHERE 41000.00 BETWEEN 20000.00 AND 60000.00
  AND NOT EXISTS (SELECT 1 FROM Staff WHERE StaffID = 'S010');
SELECT ROW_COUNT() AS rows_inserted_ok;
INSERT INTO Staff (StaffID, FirstName, LastName, `Position`, Salary, DOB)
SELECT 'S011', 'Too', 'Low', 'Trainee', 15000.00, '2000-01-01'
FROM DUAL
WHERE 15000.00 BETWEEN 20000.00 AND 60000.00
  AND NOT EXISTS (SELECT 1 FROM Staff WHERE StaffID = 'S011');
SELECT ROW_COUNT() AS rows_inserted_low;
SELECT StaffID, FirstName, LastName, Salary
FROM Staff
WHERE StaffID IN ('S010', 'S011');


-- Exercise 1.10

-- Create the table
CREATE TABLE Bench (
    ID  INT AUTO_INCREMENT PRIMARY KEY,
    Val INT
);

-- 1. Single Insert
SET @t1 = NOW(6);
INSERT INTO Bench (Val) VALUES (1);
SELECT TIMEDIFF(NOW(6), @t1) AS single_insert_time;

-- 2. Bulk Insert
TRUNCATE TABLE Bench;
SET @t2 = NOW(6);
INSERT INTO Bench (Val) 
VALUES 
    (1), (2), (3), (4), (5), 
    (6), (7), (8), (9), (10),
    (11), (12), (13), (14), (15), 
    (16), (17), (18), (19), (20);
SELECT TIMEDIFF(NOW(6), @t2) AS bulk_insert_time;

-- Cleanup
DROP TABLE Bench;