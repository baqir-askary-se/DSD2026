USE DreamHome;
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



