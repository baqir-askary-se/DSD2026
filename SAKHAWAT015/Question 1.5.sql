USE DreamHome;

CREATE TABLE HighEarners LIKE Staff;

INSERT INTO HighEarners
SELECT *
FROM Staff
WHERE Salary >= 35000;
SELECT * FROM HighEarners;