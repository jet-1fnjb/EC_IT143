USE AdventureWorks2022;
GO

/*
=====================================================
EXAMPLE 1
Table: Person.Person
Goal: Generate a missing index recommendation
=====================================================
*/

-- Turn on Actual Execution Plan in SSMS before running

SELECT *
FROM Person.Person
WHERE FirstName = 'John';
GO

/*
Review the execution plan:
- Look for a Missing Index recommendation.
- Note the Estimated Subtree Cost.
*/

-- Example index (adjust if SQL Server suggests different columns)

CREATE NONCLUSTERED INDEX IX_Person_FirstName
ON Person.Person (FirstName);
GO

-- Re-run query

SELECT *
FROM Person.Person
WHERE FirstName = 'John';
GO


/*
=====================================================
EXAMPLE 2
Table: Production.Product
Goal: Generate another missing index recommendation
=====================================================
*/

SELECT *
FROM Production.Product
WHERE Color = 'Black';
GO

/*
Review the execution plan:
- Record Estimated Subtree Cost.
- Review Missing Index recommendation.
*/

CREATE NONCLUSTERED INDEX IX_Product_Color
ON Production.Product (Color);
GO

-- Re-run query

SELECT *
FROM Production.Product
WHERE Color = 'Black';
GO