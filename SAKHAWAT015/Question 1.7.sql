USE DreamHome;

INSERT INTO Staff
(StaffID, FirstName, LastName, Position, Salary, DOB)
SELECT
'S009', 'Olivia', 'Martin', 'Analyst', 34000, '1994-08-16'
FROM DUAL
WHERE NOT EXISTS (
    SELECT 1
    FROM Staff
    WHERE StaffID = 'S009'
);

INSERT INTO Staff
(StaffID, FirstName, LastName, Position, Salary, DOB)
SELECT
'S009', 'Olivia', 'Martin', 'Analyst', 34000, '1994-08-16'
FROM DUAL
WHERE NOT EXISTS (
    SELECT 1
    FROM Staff
    WHERE StaffID = 'S009'
);

SELECT * FROM Staff
WHERE StaffID = 'S009';