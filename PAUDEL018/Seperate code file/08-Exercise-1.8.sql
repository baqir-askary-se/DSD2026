USE DreamHome;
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







