USE DreamHome;

INSERT INTO Staff
(StaffID, FirstName, LastName, Position, Salary, DOB)
SELECT
'S011', 'David', 'Clark', 'Developer', 36000, '1996-04-12'
FROM DUAL
WHERE 36000 BETWEEN 30000 AND 50000
AND NOT EXISTS (
    SELECT 1
    FROM Staff
    WHERE StaffID = 'S011'
);

INSERT INTO Staff
(StaffID, FirstName, LastName, Position, Salary, DOB)
SELECT
'S012', 'Emma', 'White', 'Analyst', 55000, '1997-08-20'
FROM DUAL
WHERE 55000 BETWEEN 30000 AND 50000
AND NOT EXISTS (
    SELECT 1
    FROM Staff
    WHERE StaffID = 'S012'
);

SELECT *
FROM Staff
WHERE StaffID IN ('S011', 'S012');