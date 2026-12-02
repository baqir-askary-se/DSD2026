USE DreamHome;
-- Exercise 1.2
INSERT INTO Staff (StaffID, FirstName, LastName, `Position`, Salary, DOB)
VALUES
    ('S002', 'Sarah',   'Johnson', 'Analyst',   32000.00, '1990-03-22'),
    ('S003', 'Suman',  'Gurung',   'Developer', 40000.00, '1985-11-02'),
    ('S004', 'Pooja',  'Tamang',   'Trainee',   18000.00, '1999-07-14'),
    ('S005', 'Bikash', 'Thapa',    'Analyst',   25000.00, '1988-01-30'),
    ('S006', 'Sabina', 'Maharjan', 'Developer', 42000.00, '1983-09-09');
SELECT StaffID, FirstName, LastName, `Position`, Salary
FROM Staff
ORDER BY StaffID;



