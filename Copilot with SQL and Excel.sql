-- Q1. Use Github Copilot to create a SalesData whose columns are CustomerID, Name, Age, City, PurchaseAmount, PurchaseDate and then ask to insert 10,000 rows of random data.

-- Create Database
CREATE DATABASE SalesDB;
Use SalesDB;

-- Create Table
CREATE TABLE SalesData (
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    Name VARCHAR(50),
    Age INT,
    City VARCHAR(50),
    PurchaseAmount DECIMAL(10,2),
    PurchaseDate DATE
);

-- Insert 10,000 Random Records
DECLARE @i INT = 1;

WHILE @i <= 10000
BEGIN
    INSERT INTO SalesData
    (
        Name,
        Age,
        City,
        PurchaseAmount,
        PurchaseDate
    )
    VALUES
    (
        CONCAT('Customer', @i),
        FLOOR(RAND(CHECKSUM(NEWID())) * 40) + 20,
        CHOOSE(
            FLOOR(RAND(CHECKSUM(NEWID())) * 5) + 1,
            'Delhi','Mumbai','Kolkata','Chennai','Bangalore'
        ),
        ROUND(RAND(CHECKSUM(NEWID())) * 5000,2),
        DATEADD(
            DAY,
            -FLOOR(RAND(CHECKSUM(NEWID())) * 365),
            GETDATE()
        )
    );

    SET @i = @i + 1;
END;

-- Q2. Use Copilot to:

-- (a) Find Total sales per city

SELECT
    City,
    SUM(PurchaseAmount) AS TotalSales
FROM SalesData
GROUP BY City;

-- (b) Top 5 cities by revenue

SELECT TOP 5
    City,
    SUM(PurchaseAmount) AS TotalRevenue
FROM SalesData
GROUP BY City
ORDER BY TotalRevenue DESC;

-- Q3. Ask Copilot:

-- Find customers with purchases above average

SELECT *
FROM SalesData
WHERE PurchaseAmount >
(
    SELECT AVG(PurchaseAmount)
    FROM SalesData
);