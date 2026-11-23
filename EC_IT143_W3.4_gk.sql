/*****************************************************************************************************************
NAME:    EC_IT143_W3.4_xx
PURPOSE: Translate eight business user and metadata questions into SQL statements using AdventureWorks.

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     11/22/2026   Your Name     1. Built this script for EC IT143 W3.4 Adventure Works - Create Answers


RUNTIME: 
0m 2s

NOTES: 
This script answers eight questions (2 Marginal, 2 Moderate, 2 Increased complexity, and 2 Metadata questions) 
sourced from the W3.3 discussion board using the AdventureWorks sample database.
******************************************************************************************************************/

USE AdventureWorks2022; -- Update to match your specific AdventureWorks version (e.g., AdventureWorks2019)
GO

-- ===============================================================================================================
-- CATEGORY 1: Business User Questions — Marginal Complexity
-- ===============================================================================================================

-- Q1: How many employees currently work at AdventureWorks?
-- Author: [Insert Classmate Name]
SELECT COUNT(*) AS TotalEmployees
FROM HumanResources.Employee
WHERE CurrentFlag = 1;
GO

-- Q2: What are the top five most expensive products based on their list price?
-- Author: [Insert Classmate Name]
SELECT TOP 5 
    Name AS ProductName,
    ProductNumber,
    ListPrice
FROM Production.Product
ORDER BY ListPrice DESC;
GO

-- ===============================================================================================================
-- CATEGORY 2: Business User Questions — Moderate Complexity
-- ===============================================================================================================

-- Q3: Which five salespeople generated the highest year-to-date sales, and what are their full names?
-- Author: [Insert Classmate Name]
SELECT TOP 5 
    p.FirstName,
    p.LastName,
    sp.SalesYTD
FROM Sales.SalesPerson AS sp
INNER JOIN Person.Person AS p
    ON sp.BusinessEntityID = p.BusinessEntityID
ORDER BY sp.SalesYTD DESC;
GO

-- Q4: How many products exist in each product category?
-- Author: [Insert Classmate Name]
SELECT 
    pc.Name AS CategoryName,
    COUNT(p.ProductID) AS ProductCount
FROM Production.Product AS p
INNER JOIN Production.ProductSubcategory AS ps
    ON p.ProductSubcategoryID = ps.ProductSubcategoryID
INNER JOIN Production.ProductCategory AS pc
    ON ps.ProductCategoryID = pc.ProductCategoryID
GROUP BY pc.Name
ORDER BY ProductCount DESC;
GO

-- ===============================================================================================================
-- CATEGORY 3: Business User Questions — Increased Complexity
-- ===============================================================================================================

-- Q5: Which customers placed more than 10 online orders in 2013, and what was their total spending?
-- Author: [Insert Classmate Name]
SELECT 
    c.CustomerID,
    p.FirstName + ' ' + p.LastName AS CustomerName,
    COUNT(soh.SalesOrderID) AS TotalOnlineOrders,
    SUM(soh.TotalDue) AS TotalSpent
FROM Sales.SalesOrderHeader AS soh
INNER JOIN Sales.Customer AS c
    ON soh.CustomerID = c.CustomerID
INNER JOIN Person.Person AS p
    ON c.PersonID = p.BusinessEntityID
WHERE soh.OnlineOrderFlag = 1
    AND YEAR(soh.OrderDate) = 2013
GROUP BY 
    c.CustomerID, 
    p.FirstName, 
    p.LastName
HAVING COUNT(soh.SalesOrderID) > 10
ORDER BY TotalSpent DESC;
GO

-- Q6: What are the top three best-selling bike models by total quantity sold, and what is their total revenue?
-- Author: [Insert Your Name]
SELECT TOP 3 
    pm.Name AS BikeModel,
    SUM(sod.OrderQty) AS TotalUnitsSold,
    SUM(sod.LineTotal) AS TotalRevenue
FROM Sales.SalesOrderDetail AS sod
INNER JOIN Production.Product AS p
    ON sod.ProductID = p.ProductID
INNER JOIN Production.ProductModel AS pm
    ON p.ProductModelID = pm.ProductModelID
INNER JOIN Production.ProductSubcategory AS ps
    ON p.ProductSubcategoryID = ps.ProductSubcategoryID
INNER JOIN Production.ProductCategory AS pc
    ON ps.ProductCategoryID = pc.ProductCategoryID
WHERE pc.Name = 'Bikes'
GROUP BY pm.Name
ORDER BY TotalUnitsSold DESC;
GO

-- ===============================================================================================================
-- CATEGORY 4: Metadata Questions (System Information Schema Views)
-- ===============================================================================================================

-- Q7: Which tables in the AdventureWorks database contain a column named 'BusinessEntityID'?
-- Author: [Insert Classmate Name]
SELECT 
    TABLE_SCHEMA,
    TABLE_NAME,
    COLUMN_NAME,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE COLUMN_NAME = 'BusinessEntityID'
ORDER BY 
    TABLE_SCHEMA, 
    TABLE_NAME;
GO

-- Q8: How many base tables exist in each schema within the AdventureWorks database?
-- Author: [Insert Your Name]
SELECT 
    TABLE_SCHEMA,
    COUNT(*) AS TableCount
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE'
GROUP BY TABLE_SCHEMA
ORDER BY TableCount DESC;
GO
