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

