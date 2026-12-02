USE DreamHome;

CREATE TABLE Product (
    ProductID INT AUTO_INCREMENT PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    Category VARCHAR(50) DEFAULT 'General',
    Price DECIMAL(10,2) NOT NULL,
    Stock INT DEFAULT 0,
    Status VARCHAR(20) DEFAULT 'Available'
);

INSERT INTO Product
(ProductName, Category, Price, Stock, Status)
VALUES
('Laptop', 'Electronics', 2500, 10, 'Available');

INSERT INTO Product
(ProductName, Price)
VALUES
('Notebook', 50);

SELECT * FROM Product;