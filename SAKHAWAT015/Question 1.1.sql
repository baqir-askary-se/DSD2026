USE DreamHome;

CREATE TABLE Staff (
    StaffID VARCHAR(10) PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Position VARCHAR(50) NOT NULL,
    Salary DECIMAL(10,2),
    DOB DATE NOT NULL
);

INSERT INTO Staff
(StaffID, FirstName, LastName, Position, Salary, DOB)
VALUES
('S001', 'John', 'Smith', 'Manager', 45000, '1980-05-15');

SELECT * FROM Staff;