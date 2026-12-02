USE DreamHome;

INSERT INTO Staff
(StaffID, FirstName, LastName, Position, Salary, DOB)
VALUES
('S007', 'Peter', 'Miller', 'Analyst', NULL, '1993-04-18');

SELECT * FROM Staff
WHERE StaffID = 'S007';