USE DreamHome;
-- Exercise 1.7
INSERT INTO Staff (StaffID, FirstName, LastName, `Position`, Salary, DOB)
SELECT 'S001', 'John', 'Smith', 'Manager', 45000.00, '1980-05-15'
WHERE NOT EXISTS (
    SELECT 1 FROM Staff WHERE StaffID = 'S001'
);
SELECT ROW_COUNT() AS rows_inserted_by_check;




