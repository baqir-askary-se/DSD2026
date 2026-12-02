USE DreamHome;

INSERT INTO Staff
(StaffID, FirstName, LastName, Position, Salary, DOB)
VALUES
('S002', 'Sarah', 'Johnson', 'Analyst', 32000, '1990-03-12'),
('S003', 'Robert', 'Brown', 'Analyst', 27000, '1988-07-21'),
('S004', 'Michael', 'Davis', 'Developer', 42000, '1985-11-08'),
('S005', 'Emily', 'Wilson', 'Developer', 39000, '1992-02-14'),
('S006', 'Daniel', 'Taylor', 'Trainee', 22000, '2000-09-30');

SELECT * FROM Staff ORDER BY StaffID;