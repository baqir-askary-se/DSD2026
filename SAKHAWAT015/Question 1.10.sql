USE DreamHome;

DROP TABLE IF EXISTS PerformanceTest;

CREATE TABLE PerformanceTest (
    TestID INT PRIMARY KEY,
    EmployeeName VARCHAR(50),
    Salary DECIMAL(10,2)
);

INSERT INTO PerformanceTest
VALUES (1, 'Employee One', 30000);

INSERT INTO PerformanceTest
VALUES (2, 'Employee Two', 32000);

INSERT INTO PerformanceTest
VALUES (3, 'Employee Three', 34000);

INSERT INTO PerformanceTest
VALUES (4, 'Employee Four', 36000);

INSERT INTO PerformanceTest
VALUES (5, 'Employee Five', 38000);


SELECT COUNT(*) AS SingleInsertCount
FROM PerformanceTest;

TRUNCATE TABLE PerformanceTest;

INSERT INTO PerformanceTest
(TestID, EmployeeName, Salary)
VALUES
(1, 'Employee One', 30000),
(2, 'Employee Two', 32000),
(3, 'Employee Three', 34000),
(4, 'Employee Four', 36000),
(5, 'Employee Five', 38000);

SELECT COUNT(*) AS BulkInsertCount
FROM PerformanceTest;