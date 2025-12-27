CREATE DATABASE Market
CREATE TABLE Products
(
Id INT PRIMARY KEY IDENTITY,
[Name] NVARCHAR(20),
Price DECIMAL(18,2)
);
ALTER TABLE Products ADD Brand NVARCHAR(20)
 
INSERT INTO Products ([Name], Price, Brand)
VALUES
('Laptop', 1200.00, 'Dell'),
('Smartphone', 850.50, 'Samsung'),
('Tablet', 430.99, 'Apple'),
('Monitor', 299.99, 'LG'),
('Keyboard', 45.75, 'Logitech'),
('Mouse', 25.50, 'Logitech'),
('Printer', 180.00, 'HP'),
('Headphones', 95.90, 'Sony'),
('Speaker', 150.00, 'JBL'),
('Smartwatch', 220.00, 'Xiaomi'),
('Camera', 640.00, 'Canon'),
('PowerBank', 39.99, 'Anker'),
('Router', 89.50, 'TP-Link'),
('SSD', 110.00, 'Samsung'),
('USB Cable', 9.99, 'Baseus');

UPDATE Products SET Brand='Apple' WHERE Id=11

DELETE FROM Products WHERE Id=7

SELECT * FROM Products p WHERE p.Price<(SELECT AVG(Price) FROM Products)
SELECT * FROM Products p WHERE p.Price>10
SELECT 
    Name + ' - ' + Brand AS ProductInfo
FROM Products
WHERE LEN(Brand) > 5;



CREATE TABLE Employee
(
Id INT PRIMARY KEY IDENTITY,
Fullname NVARCHAR(255) NOT NULL,
Age INT CHECK(Age>0) NOT NULL,
Email NVARCHAR(20) NOT NULL UNIQUE,
Salary DECIMAL(18,2) NOT NULL CHECK(Salary>=300 AND Salary<=2000)
);
ALTER TABLE Employee
ALTER COLUMN Email NVARCHAR(255) NOT NULL 

INSERT INTO Employee (Fullname, Age, Email, Salary)
VALUES
('Liam Carter', 22, 'liam.carter22@mail.com', 320.50),
('Alice Johnson', 34, 'alice.johnson@example.com', 1800.00),
('Michael Brown', 45, 'michael.brown@example.com', 2000.00),
('Emma Davis', 29, 'emma.davis@example.com', 1200.75),
('David Wilson', 38, 'david.wilson@example.com', 1750.20),
('Sophia Martinez', 26, 'sophia.martinez@example.com', 950.00),
('James Anderson', 41, 'james.anderson@example.com', 1600.00),
('Olivia Thomas', 31, 'olivia.thomas@example.com', 1100.50),
('Daniel Taylor', 36, 'daniel.taylor@example.com', 1400.25),
('Mia Moore', 27, 'mia.moore@example.com', 1050.00),
('William Jackson', 50, 'william.jackson@example.com', 1900.75),
('Ava White', 24, 'ava.white@example.com', 850.00);

SELECT * FROM Employee
DELETE FROM Employee WHERE Id=9
UPDATE Employee SET Fullname='Micheal Jackson' WHERE Age=50


