/*
Step 4 - Research and Test

Research Sources:

https://learn.microsoft.com/en-us/sql/t-sql/functions/left-transact-sql
https://learn.microsoft.com/en-us/sql/t-sql/functions/charindex-transact-sql

Purpose:
Extract the first name from ContactName by finding the first space.
*/

USE EC_IT143_DA;
GO

SELECT 
    ContactName,
    LEFT(ContactName, CHARINDEX(' ', ContactName + ' ') - 1) AS FirstName
FROM dbo.t_w3_schools_customers;
GO