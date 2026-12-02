USE DreamHome;
-- Exercise 1.3
INSERT INTO Staff (StaffID, FirstName, LastName, `Position`, Salary, DOB)
VALUES ('S007', 'Peter', 'Miller', 'Developer', NULL, '1992-02-11');
SELECT StaffID, FirstName, LastName, `Position`, Salary
FROM Staff
WHERE StaffID = 'S007';



