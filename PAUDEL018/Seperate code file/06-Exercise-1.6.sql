USE DreamHome;
-- Exercise 1.6
CREATE TABLE Product (
    ProductID   INT           NOT NULL PRIMARY KEY,
    ProductName VARCHAR(100)  NOT NULL,
    UnitPrice   DECIMAL(10,2) DEFAULT 0.00,
    StockQty    INT           DEFAULT 0,
    CreatedAt   TIMESTAMP     DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO Product (ProductID, ProductName)
VALUES (1, 'Notebook');
INSERT INTO Product (ProductID, ProductName, UnitPrice, StockQty)
VALUES (2, 'Pen', 1.50, 100);
INSERT INTO Product (ProductID, ProductName)
VALUES (3, 'Eraser');
SELECT * FROM Product ORDER BY ProductID;





