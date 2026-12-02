USE EcommerceDB;

CREATE TABLE IF NOT EXISTS SalesData (
    OrderID INT,
    CustomerName VARCHAR(50),
    ProductName VARCHAR(50),
    CategoryName VARCHAR(50),
    SaleDate DATE,
    Quantity INT,
    UnitPrice DECIMAL(10,2)
);

INSERT INTO SalesData VALUES
(1,'Joni','Mobile','Electronics','2026-01-10',2,15000),
(2,'Priya','Laptop','Electronics','2026-01-12',1,45000),
(3,'Kavi','Headphone','Accessories','2026-02-05',3,2000),
(4,'Joni','Mobile','Electronics','2026-02-10',1,15000),
(5,'Priya','Mouse','Accessories','2026-03-01',2,500);

SELECT COUNT(*) AS TotalOrders FROM SalesData;

SELECT SUM(Quantity * UnitPrice) AS TotalRevenue
FROM SalesData;

SELECT AVG(UnitPrice) AS AveragePrice,
       MIN(UnitPrice) AS MinimumPrice,
       MAX(UnitPrice) AS MaximumPrice
FROM SalesData;

SELECT COUNT(DISTINCT OrderID) AS TotalOrders,
       SUM(Quantity * UnitPrice) AS Revenue,
       AVG(Quantity * UnitPrice) AS AverageOrderValue,
       MAX(Quantity * UnitPrice) AS HighestOrder,
       MIN(Quantity * UnitPrice) AS LowestOrder
FROM SalesData;

SELECT SUM(Quantity * UnitPrice) AS PeriodSales
FROM SalesData
WHERE SaleDate BETWEEN '2026-01-01' AND '2026-12-31';

SELECT CustomerName,
       COUNT(DISTINCT OrderID) AS TotalOrders,
       SUM(Quantity * UnitPrice) AS TotalSpent
FROM SalesData
GROUP BY CustomerName
ORDER BY TotalSpent DESC;

SELECT AVG(Spent) AS AverageSpending
FROM (
    SELECT CustomerName,
           SUM(Quantity * UnitPrice) AS Spent
    FROM SalesData
    GROUP BY CustomerName
) A;

SELECT CustomerName,
       SUM(Quantity * UnitPrice) AS Spending
FROM SalesData
GROUP BY CustomerName
ORDER BY Spending DESC
LIMIT 5;

SELECT CustomerName, COUNT(DISTINCT OrderID) AS Orders
FROM SalesData
GROUP BY CustomerName
ORDER BY Orders DESC
LIMIT 5;

SELECT CustomerName, COUNT(DISTINCT OrderID) AS Orders
FROM SalesData
GROUP BY CustomerName
HAVING COUNT(DISTINCT OrderID) >= 2;
SELECT ProductName, SUM(Quantity) AS QuantitySold
FROM SalesData
GROUP BY ProductName
ORDER BY QuantitySold DESC
LIMIT 5;

SELECT ProductName,
       SUM(Quantity * UnitPrice) AS Revenue
FROM SalesData
GROUP BY ProductName
ORDER BY Revenue DESC
LIMIT 5;

SELECT ProductName, SUM(Quantity) AS QuantitySold
FROM SalesData
GROUP BY ProductName
ORDER BY QuantitySold ASC
LIMIT 5;

SELECT SUM(Quantity * UnitPrice) AS Revenue,
       COUNT(DISTINCT OrderID) AS Orders,
       AVG(Quantity * UnitPrice) AS AverageOrderValue,
       MAX(Quantity * UnitPrice) AS HighestOrderValue
FROM SalesData;

SELECT CustomerName,
       COUNT(DISTINCT OrderID) AS Orders,
       SUM(Quantity * UnitPrice) AS Spending
FROM SalesData
GROUP BY CustomerName
ORDER BY Spending DESC;

SELECT ProductName,
       SUM(Quantity) AS QuantitySold,
       SUM(Quantity * UnitPrice) AS Revenue
FROM SalesData
GROUP BY ProductName
ORDER BY Revenue DESC;

SELECT CategoryName,
       SUM(Quantity) AS TotalUnits,
       SUM(Quantity * UnitPrice) AS TotalRevenue
FROM SalesData
GROUP BY CategoryName;
