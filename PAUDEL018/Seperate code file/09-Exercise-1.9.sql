USE DreamHome;
-- Exercise 1.9
INSERT INTO Staff (StaffID, FirstName, LastName, `Position`, Salary, DOB)
SELECT 'S010', 'Rohan', 'Adhikari', 'Developer', 41000.00, '1995-04-12'
WHERE 41000.00 BETWEEN 20000.00 AND 60000.00
  AND NOT EXISTS (SELECT 1 FROM Staff WHERE StaffID = 'S010');
SELECT ROW_COUNT() AS rows_inserted_ok;
INSERT INTO Staff (StaffID, FirstName, LastName, `Position`, Salary, DOB)
SELECT 'S011', 'Too', 'Low', 'Trainee', 15000.00, '2000-01-01'
FROM DUAL
WHERE 15000.00 BETWEEN 20000.00 AND 60000.00
  AND NOT EXISTS (SELECT 1 FROM Staff WHERE StaffID = 'S011');
SELECT ROW_COUNT() AS rows_inserted_low;
SELECT StaffID, FirstName, LastName, Salary
FROM Staff
WHERE StaffID IN ('S010', 'S011');


