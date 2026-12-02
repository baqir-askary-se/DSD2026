USE DreamHome;


CREATE TABLE Department (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(50) NOT NULL
);

ALTER TABLE Staff
ADD DepartmentID INT NULL;

ALTER TABLE Staff
ADD CONSTRAINT fk_staff_department
FOREIGN KEY (DepartmentID)
REFERENCES Department(DepartmentID);

INSERT INTO Department
(DepartmentID, DepartmentName)
VALUES
(1, 'IT'),
(2, 'Human Resources');

INSERT INTO Staff
(StaffID, FirstName, LastName, Position, Salary, DOB, DepartmentID)
VALUES
('S010', 'James', 'Wilson', 'IT Officer', 36000, '1995-05-10', 1);

SELECT
    Staff.StaffID,
    Staff.FirstName,
    Staff.LastName,
    Department.DepartmentName
FROM Staff
INNER JOIN Department
ON Staff.DepartmentID = Department.DepartmentID;