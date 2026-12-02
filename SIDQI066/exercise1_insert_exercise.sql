-- =====================================================
-- Exercise Set 1: Basic INSERT Operations
-- Database: DreamHome   (MySQL 8.x)
-- =====================================================

CREATE DATABASE IF NOT EXISTS DreamHome;
USE DreamHome;

-- Clean start so the script can be re-run
DROP TABLE IF EXISTS HighEarners;
DROP TABLE IF EXISTS Staff;
DROP TABLE IF EXISTS Department;
DROP TABLE IF EXISTS Product;
DROP TABLE IF EXISTS PerfTest;

-- -----------------------------------------------------
-- Exercise 1.1: Insert a Single Record
-- -----------------------------------------------------
CREATE TABLE Staff (
    StaffID   VARCHAR(10) PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName  VARCHAR(50) NOT NULL,
    Position  VARCHAR(50),
    Salary    DECIMAL(10,2),
    DOB       DATE
);

INSERT INTO Staff (StaffID, FirstName, LastName, Position, Salary, DOB)
VALUES ('S001', 'John', 'Smith', 'Manager', 45000, '1980-05-15');

SELECT * FROM Staff;

-- -----------------------------------------------------
-- Exercise 1.2: Insert Multiple Records (one statement)
-- -----------------------------------------------------
INSERT INTO Staff (StaffID, FirstName, LastName, Position, Salary, DOB)
VALUES
('S002', 'Sarah',   'Johnson', 'Analyst',   32000, '1990-03-22'),
('S003', 'David',   'Brown',   'Developer', 40000, '1988-11-02'),
('S004', 'Emily',   'Davis',   'Analyst',   33000, '1992-07-14'),
('S005', 'Michael', 'Wilson',  'Trainee',   20000, '1999-01-30'),
('S006', 'Laura',   'Garcia',  'Developer', 42000, '1985-09-09');

SELECT * FROM Staff;

-- -----------------------------------------------------
-- Exercise 1.3: Insert with NULL Values (no salary)
-- -----------------------------------------------------
INSERT INTO Staff (StaffID, FirstName, LastName, Position, Salary, DOB)
VALUES ('S007', 'Peter', 'Miller', 'Trainee', NULL, '1998-03-10');

SELECT * FROM Staff WHERE Salary IS NULL;

-- -----------------------------------------------------
-- Exercise 1.4: Insert with Different Column Order
-- -----------------------------------------------------
INSERT INTO Staff (LastName, StaffID, FirstName, Position, Salary, DOB)
VALUES ('Thompson', 'S008', 'Jessica', 'Supervisor', 38000, '1991-06-20');

SELECT * FROM Staff WHERE StaffID = 'S008';

-- -----------------------------------------------------
-- Exercise 1.5: Bulk Insert with INSERT ... SELECT
-- -----------------------------------------------------
CREATE TABLE HighEarners (
    StaffID   VARCHAR(10) PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName  VARCHAR(50),
    Position  VARCHAR(50),
    Salary    DECIMAL(10,2),
    DOB       DATE
);

INSERT INTO HighEarners (StaffID, FirstName, LastName, Position, Salary, DOB)
SELECT StaffID, FirstName, LastName, Position, Salary, DOB
FROM Staff
WHERE Salary >= 35000;

SELECT * FROM HighEarners;

-- -----------------------------------------------------
-- Exercise 1.6: Insert with DEFAULT Values
-- -----------------------------------------------------
CREATE TABLE Product (
    ProductID INT AUTO_INCREMENT PRIMARY KEY,
    Name      VARCHAR(100) NOT NULL,
    Price     DECIMAL(10,2) DEFAULT 9.99,
    Stock     INT DEFAULT 0,
    Status    VARCHAR(20) DEFAULT 'Active',
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Without optional columns -> defaults are used
INSERT INTO Product (Name) VALUES ('Notebook');

-- With some optional columns
INSERT INTO Product (Name, Price) VALUES ('Pen', 1.50);

-- With all columns specified
INSERT INTO Product (Name, Price, Stock, Status)
VALUES ('Laptop', 899.00, 15, 'Active');

-- Explicit DEFAULT keyword
INSERT INTO Product (Name, Price, Stock) VALUES ('Mouse', DEFAULT, 40);

SELECT * FROM Product;

-- -----------------------------------------------------
-- Exercise 1.7: Handle Duplicate Keys Safely
-- -----------------------------------------------------
-- (a) Plain insert would fail with "Duplicate entry 'S001'":
-- INSERT INTO Staff (StaffID, FirstName, LastName, Position, Salary, DOB)
-- VALUES ('S001', 'John', 'Smith', 'Manager', 45000, '1980-05-15');

-- (b) INSERT IGNORE: skips the duplicate row (gives a warning, no error)
INSERT IGNORE INTO Staff (StaffID, FirstName, LastName, Position, Salary, DOB)
VALUES ('S001', 'John', 'Smith', 'Manager', 45000, '1980-05-15');
SHOW WARNINGS;

-- (c) ON DUPLICATE KEY UPDATE: update the row if it already exists
INSERT INTO Staff (StaffID, FirstName, LastName, Position, Salary, DOB)
VALUES ('S001', 'John', 'Smith', 'Manager', 45000, '1980-05-15') AS new_row
ON DUPLICATE KEY UPDATE Salary = new_row.Salary;

-- (d) Check first with WHERE NOT EXISTS
INSERT INTO Staff (StaffID, FirstName, LastName, Position, Salary, DOB)
SELECT 'S001', 'John', 'Smith', 'Manager', 45000, '1980-05-15'
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM Staff WHERE StaffID = 'S001');
-- 0 rows affected, because S001 already exists

SELECT COUNT(*) AS S001_count FROM Staff WHERE StaffID = 'S001';

-- -----------------------------------------------------
-- Exercise 1.8: Multi-Table Insert (Related Records)
-- -----------------------------------------------------
CREATE TABLE Department (
    DeptID   INT PRIMARY KEY,
    DeptName VARCHAR(50) NOT NULL
);

-- Link Staff to Department with a foreign key
ALTER TABLE Staff
    ADD COLUMN DeptID INT NULL,
    ADD CONSTRAINT fk_staff_dept FOREIGN KEY (DeptID) REFERENCES Department(DeptID);

-- Parent record first, then child record
INSERT INTO Department (DeptID, DeptName) VALUES (1, 'Sales'), (2, 'IT');

INSERT INTO Staff (StaffID, FirstName, LastName, Position, Salary, DOB, DeptID)
VALUES ('S009', 'Anna', 'Lopez', 'Developer', 41000, '1994-02-11', 2);

-- Referential integrity test: DeptID 99 does not exist -> this FAILS (error 1452)
-- INSERT INTO Staff (StaffID, FirstName, LastName, Position, Salary, DOB, DeptID)
-- VALUES ('S010', 'Tom', 'Reed', 'Analyst', 31000, '1993-04-04', 99);

SELECT s.StaffID, s.FirstName, s.LastName, d.DeptName
FROM Staff s
JOIN Department d ON s.DeptID = d.DeptID;

-- -----------------------------------------------------
-- Exercise 1.9: Conditional Insert (business logic)
-- Rule: salary must be between 20000 and 100000
-- -----------------------------------------------------
-- Valid salary -> row is inserted
SET @newSalary = 36000;
INSERT INTO Staff (StaffID, FirstName, LastName, Position, Salary, DOB)
SELECT 'S011', 'Kevin', 'Lee', 'Developer', @newSalary, '1993-09-09'
FROM DUAL
WHERE @newSalary BETWEEN 20000 AND 100000;

-- Invalid salary -> 0 rows inserted
SET @newSalary = 5000;
INSERT INTO Staff (StaffID, FirstName, LastName, Position, Salary, DOB)
SELECT 'S012', 'Mia', 'Chen', 'Analyst', @newSalary, '1995-12-01'
FROM DUAL
WHERE @newSalary BETWEEN 20000 AND 100000;

SELECT StaffID, FirstName, Salary FROM Staff WHERE StaffID IN ('S011', 'S012');
-- Only S011 appears

-- -----------------------------------------------------
-- Exercise 1.10: Performance - Single vs Bulk Insert
-- -----------------------------------------------------
CREATE TABLE PerfTest (
    ID  INT AUTO_INCREMENT PRIMARY KEY,
    Val VARCHAR(20)
);

DROP PROCEDURE IF EXISTS single_inserts;
DELIMITER $$
CREATE PROCEDURE single_inserts()
BEGIN
    DECLARE i INT DEFAULT 1;
    WHILE i <= 1000 DO
        INSERT INTO PerfTest (Val) VALUES (CONCAT('row', i));
        SET i = i + 1;
    END WHILE;
END$$
DELIMITER ;

-- Approach A: 1000 separate INSERT statements
SET @t1 = NOW(6);
CALL single_inserts();
SELECT TIMESTAMPDIFF(MICROSECOND, @t1, NOW(6)) / 1000 AS single_insert_ms;

TRUNCATE TABLE PerfTest;

-- Approach B: one bulk INSERT of 1000 rows
SET @t2 = NOW(6);
INSERT INTO PerfTest (Val)
WITH RECURSIVE seq AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1 FROM seq WHERE n < 1000
)
SELECT CONCAT('row', n) FROM seq;
SELECT TIMESTAMPDIFF(MICROSECOND, @t2, NOW(6)) / 1000 AS bulk_insert_ms;

SELECT COUNT(*) AS rows_inserted FROM PerfTest;

-- Final check of the Staff table
SELECT * FROM Staff;
