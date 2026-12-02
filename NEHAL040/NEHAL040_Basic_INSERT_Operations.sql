-- =====================================================================
--  Database Systems Design (DSD2026)
--  Exercise Set 1: Basic INSERT Operations
--  Student : NEHAL_20243120040   (folder / branch: NEHAL040)
--  DBMS    : MySQL Community Server 8.x  (run in MySQL Workbench)
--  Database: DreamHome
-- =====================================================================

-- Workbench turns on "safe updates" by default, which blocks UPDATE/DELETE
-- whose WHERE clause is not on a key column (used in Exercise 1.8).
SET SQL_SAFE_UPDATES = 0;

CREATE DATABASE IF NOT EXISTS DreamHome;
USE DreamHome;

-- Clean start so the script can be run again from the top
SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS HighEarners, Product, Department, Staff_Single, Staff_Bulk, Staff;
SET FOREIGN_KEY_CHECKS = 1;

-- ---------------------------------------------------------------------
-- Exercise 1.1: Insert a Single Record
-- Create a Staff table and insert John Smith.
-- ---------------------------------------------------------------------
CREATE TABLE Staff (
    staffNo   VARCHAR(5)    NOT NULL,
    fName     VARCHAR(30)   NOT NULL,
    lName     VARCHAR(30)   NOT NULL,
    position  VARCHAR(30)   NOT NULL,
    salary    DECIMAL(9,2)  NULL,           -- NULL allowed (Exercise 1.3)
    DOB       DATE          NULL,
    CONSTRAINT pk_staff PRIMARY KEY (staffNo),
    CONSTRAINT chk_staff_salary CHECK (salary IS NULL OR salary > 0)
);

INSERT INTO Staff (staffNo, fName, lName, position, salary, DOB)
VALUES ('S001', 'John', 'Smith', 'Manager', 45000, '1980-05-15');

SELECT * FROM Staff;

-- ---------------------------------------------------------------------
-- Exercise 1.2: Insert Multiple Records (5 staff in ONE statement)
-- ---------------------------------------------------------------------
INSERT INTO Staff (staffNo, fName, lName, position, salary, DOB) VALUES
    ('S002', 'Sarah', 'Johnson', 'Analyst',   32000, '1988-03-22'),
    ('S003', 'David', 'Brown',   'Developer', 40000, '1985-11-02'),
    ('S004', 'Emily', 'Davis',   'Analyst',   28000, '1993-07-14'),
    ('S005', 'Mark',  'Wilson',  'Developer', 36000, '1990-01-30'),
    ('S006', 'Linda', 'Taylor',  'Trainee',   18000, '1999-09-09');

SELECT * FROM Staff;

-- ---------------------------------------------------------------------
-- Exercise 1.3: Insert with NULL Values (salary not yet known)
-- ---------------------------------------------------------------------
-- Way 1: write NULL explicitly
INSERT INTO Staff (staffNo, fName, lName, position, salary, DOB)
VALUES ('S007', 'Peter', 'Miller', 'Trainee', NULL, '2000-04-18');

SELECT * FROM Staff WHERE salary IS NULL;

-- ---------------------------------------------------------------------
-- Exercise 1.4: Insert with Different Column Order
-- Columns do not have to be in table order; values just match the list.
-- ---------------------------------------------------------------------
INSERT INTO Staff (lName, staffNo, fName, position, salary, DOB)
VALUES ('Thompson', 'S008', 'Jessica', 'Supervisor', 38000, '1991-06-20');

SELECT * FROM Staff WHERE staffNo = 'S008';

-- ---------------------------------------------------------------------
-- Exercise 1.5: Bulk Insert with INSERT ... SELECT
-- Copy staff earning 35000 or more into a new table HighEarners.
-- ---------------------------------------------------------------------
CREATE TABLE HighEarners (
    staffNo   VARCHAR(5)    NOT NULL PRIMARY KEY,
    fName     VARCHAR(30)   NOT NULL,
    lName     VARCHAR(30)   NOT NULL,
    position  VARCHAR(30)   NOT NULL,
    salary    DECIMAL(9,2)  NOT NULL
);

INSERT INTO HighEarners (staffNo, fName, lName, position, salary)
SELECT staffNo, fName, lName, position, salary
FROM   Staff
WHERE  salary >= 35000;

SELECT * FROM HighEarners ORDER BY salary DESC;

-- ---------------------------------------------------------------------
-- Exercise 1.6: Insert with DEFAULT Values
-- ---------------------------------------------------------------------
CREATE TABLE Product (
    productID   INT           NOT NULL AUTO_INCREMENT PRIMARY KEY,
    productName VARCHAR(50)   NOT NULL,
    price       DECIMAL(8,2)  NOT NULL DEFAULT 0.00,
    quantity    INT           NOT NULL DEFAULT 0,
    status      VARCHAR(15)   NOT NULL DEFAULT 'Available',
    createdAt   TIMESTAMP     NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- (a) all optional columns specified
INSERT INTO Product (productName, price, quantity, status)
VALUES ('Office Desk', 250.00, 10, 'Available');

-- (b) optional columns left out -> defaults are used
INSERT INTO Product (productName) VALUES ('Office Chair');

-- (c) the DEFAULT keyword written explicitly
INSERT INTO Product (productName, price, quantity, status)
VALUES ('Filing Cabinet', 120.00, DEFAULT, DEFAULT);

SELECT * FROM Product;

-- ---------------------------------------------------------------------
-- Exercise 1.7: Insert and Handle Duplicate Key Prevention
-- ---------------------------------------------------------------------
-- Plain INSERT of an existing key fails:
--   INSERT INTO Staff (staffNo, fName, lName, position, salary, DOB)
--   VALUES ('S001', 'John', 'Smith', 'Manager', 45000, '1980-05-15');
--   -> Error 1062: Duplicate entry 'S001' for key 'staff.PRIMARY'

-- Method 1: INSERT ... SELECT ... WHERE NOT EXISTS (standard SQL)
INSERT INTO Staff (staffNo, fName, lName, position, salary, DOB)
SELECT 'S009', 'Robert', 'Clark', 'Developer', 34000, '1994-02-11'
FROM   DUAL
WHERE  NOT EXISTS (SELECT 1 FROM Staff WHERE staffNo = 'S009');

-- Running the same statement again inserts 0 rows (no error)
INSERT INTO Staff (staffNo, fName, lName, position, salary, DOB)
SELECT 'S009', 'Robert', 'Clark', 'Developer', 34000, '1994-02-11'
FROM   DUAL
WHERE  NOT EXISTS (SELECT 1 FROM Staff WHERE staffNo = 'S009');

-- Method 2: INSERT IGNORE (MySQL) - duplicate is skipped with a warning
INSERT IGNORE INTO Staff (staffNo, fName, lName, position, salary, DOB)
VALUES ('S001', 'John', 'Smith', 'Manager', 45000, '1980-05-15');
SHOW WARNINGS;

-- Method 3: ON DUPLICATE KEY UPDATE (MySQL "upsert")
INSERT INTO Staff (staffNo, fName, lName, position, salary, DOB)
VALUES ('S004', 'Emily', 'Davis', 'Analyst', 29000, '1993-07-14')
ON DUPLICATE KEY UPDATE salary = VALUES(salary);

SELECT * FROM Staff ORDER BY staffNo;

-- ---------------------------------------------------------------------
-- Exercise 1.8: Multi-Table Insert (Related Records)
-- Department (parent) and Staff (child) linked by a foreign key.
-- ---------------------------------------------------------------------
CREATE TABLE Department (
    deptNo    VARCHAR(4)   NOT NULL PRIMARY KEY,
    deptName  VARCHAR(40)  NOT NULL UNIQUE,
    location  VARCHAR(40)  NULL
);

ALTER TABLE Staff
    ADD COLUMN deptNo VARCHAR(4) NULL,
    ADD CONSTRAINT fk_staff_dept FOREIGN KEY (deptNo)
        REFERENCES Department (deptNo)
        ON UPDATE CASCADE ON DELETE SET NULL;

-- 1) Insert the parent rows first
INSERT INTO Department (deptNo, deptName, location) VALUES
    ('D01', 'Management',  'Glasgow'),
    ('D02', 'Analytics',   'London'),
    ('D03', 'Development', 'Aberdeen');

-- 2) Insert / link the child rows (in one transaction)
START TRANSACTION;
    INSERT INTO Department (deptNo, deptName, location)
    VALUES ('D04', 'Training', 'Glasgow');

    INSERT INTO Staff (staffNo, fName, lName, position, salary, DOB, deptNo)
    VALUES ('S010', 'Anna', 'White', 'Trainee', 17000, '2001-12-01', 'D04');
COMMIT;

UPDATE Staff SET deptNo = 'D01' WHERE position IN ('Manager', 'Supervisor');
UPDATE Staff SET deptNo = 'D02' WHERE position = 'Analyst';
UPDATE Staff SET deptNo = 'D03' WHERE position = 'Developer';
UPDATE Staff SET deptNo = 'D04' WHERE position = 'Trainee';

-- Referential integrity: a staff member in a non-existent department fails
--   INSERT INTO Staff (staffNo, fName, lName, position, salary, DOB, deptNo)
--   VALUES ('S099', 'Test', 'User', 'Analyst', 30000, '1995-01-01', 'D99');
--   -> Error 1452: Cannot add or update a child row: a foreign key constraint fails

SELECT s.staffNo, s.fName, s.lName, s.position, d.deptName
FROM   Staff s LEFT JOIN Department d ON s.deptNo = d.deptNo
ORDER  BY s.staffNo;

-- ---------------------------------------------------------------------
-- Exercise 1.9: Conditional Insert Based on Business Logic
-- Rule: insert only if salary is between 15000 and 60000
--       AND the department exists.
-- ---------------------------------------------------------------------
-- Satisfies the rule -> 1 row inserted
INSERT INTO Staff (staffNo, fName, lName, position, salary, DOB, deptNo)
SELECT 'S011', 'Kevin', 'Lewis', 'Analyst', 31000, '1996-08-08', 'D02'
FROM   DUAL
WHERE  31000 BETWEEN 15000 AND 60000
  AND  EXISTS (SELECT 1 FROM Department WHERE deptNo = 'D02');

-- Breaks the rule (salary 75000 too high) -> 0 rows inserted
INSERT INTO Staff (staffNo, fName, lName, position, salary, DOB, deptNo)
SELECT 'S012', 'Laura', 'Hall', 'Developer', 75000, '1987-10-10', 'D03'
FROM   DUAL
WHERE  75000 BETWEEN 15000 AND 60000
  AND  EXISTS (SELECT 1 FROM Department WHERE deptNo = 'D03');

SELECT staffNo, fName, lName, salary FROM Staff WHERE staffNo IN ('S011', 'S012');

-- ---------------------------------------------------------------------
-- Exercise 1.10: Performance Comparison - Single vs Bulk Insert
-- ---------------------------------------------------------------------
CREATE TABLE Staff_Single LIKE Staff;
CREATE TABLE Staff_Bulk   LIKE Staff;

-- (a) Single-row inserts: one statement per row
SET @t0 = NOW(6);
INSERT INTO Staff_Single (staffNo, fName, lName, position, salary) VALUES ('T001','A','One',  'Clerk',20000);
INSERT INTO Staff_Single (staffNo, fName, lName, position, salary) VALUES ('T002','B','Two',  'Clerk',20000);
INSERT INTO Staff_Single (staffNo, fName, lName, position, salary) VALUES ('T003','C','Three','Clerk',20000);
INSERT INTO Staff_Single (staffNo, fName, lName, position, salary) VALUES ('T004','D','Four', 'Clerk',20000);
INSERT INTO Staff_Single (staffNo, fName, lName, position, salary) VALUES ('T005','E','Five', 'Clerk',20000);
INSERT INTO Staff_Single (staffNo, fName, lName, position, salary) VALUES ('T006','F','Six',  'Clerk',20000);
INSERT INTO Staff_Single (staffNo, fName, lName, position, salary) VALUES ('T007','G','Seven','Clerk',20000);
INSERT INTO Staff_Single (staffNo, fName, lName, position, salary) VALUES ('T008','H','Eight','Clerk',20000);
INSERT INTO Staff_Single (staffNo, fName, lName, position, salary) VALUES ('T009','I','Nine', 'Clerk',20000);
INSERT INTO Staff_Single (staffNo, fName, lName, position, salary) VALUES ('T010','J','Ten',  'Clerk',20000);
SET @t1 = NOW(6);

-- (b) Bulk insert: the same 10 rows in ONE statement
INSERT INTO Staff_Bulk (staffNo, fName, lName, position, salary) VALUES
    ('T001','A','One',  'Clerk',20000), ('T002','B','Two',  'Clerk',20000),
    ('T003','C','Three','Clerk',20000), ('T004','D','Four', 'Clerk',20000),
    ('T005','E','Five', 'Clerk',20000), ('T006','F','Six',  'Clerk',20000),
    ('T007','G','Seven','Clerk',20000), ('T008','H','Eight','Clerk',20000),
    ('T009','I','Nine', 'Clerk',20000), ('T010','J','Ten',  'Clerk',20000);
SET @t2 = NOW(6);

SELECT TIMESTAMPDIFF(MICROSECOND, @t0, @t1) AS single_inserts_microseconds,
       TIMESTAMPDIFF(MICROSECOND, @t1, @t2) AS bulk_insert_microseconds;
-- Observation: the bulk insert needs one parse, one network round trip and
-- one commit instead of ten, so it is faster; the gap grows with row count.
-- (Workbench's Action Output panel also shows the duration of each statement.)

-- Final state of the Staff table
SELECT * FROM Staff ORDER BY staffNo;
