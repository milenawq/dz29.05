use mydb
go

DROP TABLE IF EXISTS Products

CREATE TABLE Products
(
    Id INT IDENTITY(1,1) PRIMARY KEY,
    ProductName NVARCHAR(50),
    Description NVARCHAR(100),
    Price INT,
    CreatedDate DATE,
    PriceText NVARCHAR(30)
);

INSERT INTO Products (ProductName, Description, Price, CreatedDate, PriceText) VALUES
('Laptop-Pro', 'Powerful/SQL/laptop', 50000, '2022-01-10', '50,000.00'),
('Phone-12', ' Smart SQL phone ', 30000, '2021-05-15', '30,000.00'),
('Cat-Food', 'Food for кішка', 500, '2020-03-12', '500.00'),
('Keyboard-Gaming', 'Gaming/keyboard/model-2023', 2500, '2023-07-01', '2,500.00'),
('Mouse-Wireless', 'Wireless/mouse/version-15', 1200, '2021-11-20', '1,200.00'),
('Monitor-4K', ' Professional SQL monitor ', 15000, '2024-02-01', '15,000.00');

SELECT YEAR(CreatedDate) FROM Products 

SELECT * FROM Products WHERE Description LIKE '%SQL%'

SELECT REPLACE(Description, 'кішка', 'собака') AS NewDescription FROM Products

SELECT LEFT(ProductName, CHARINDEX('-', ProductName) - 1) FROM Products WHERE ProductName LIKE '%-%'

SELECT RIGHT(Description, CHARINDEX('/', REVERSE(Description)) - 1) FROM Products WHERE Description LIKE '%/%'

SELECT ProductName, REPLACE(REPLACE(REPLACE(PriceText, '.', ''), ',', ''), ' ', '') AS OnlyDigits FROM Products

SELECT DATENAME(WEEKDAY, CreatedDate) AS WeekDay FROM Products

SELECT * FROM Products WHERE Price < 10

SELECT AVG(Price) AS AvgPrice FROM Products

SELECT SUM(Price) AS TotalPrice FROM Products WHERE CreatedDate > '2021-01-01'

SELECT FORMAT(CreatedDate, 'MM-yyyy') AS MonthYear FROM Products

SELECT TRIM(ProductName) FROM Products

SELECT DATEDIFF(DAY, '2026-01-01', '2026-01-15') 

SELECT ProductName, SUM(Price) AS TotalPrice FROM Products GROUP BY ProductName

SELECT UPPER(ProductName) FROM Products
