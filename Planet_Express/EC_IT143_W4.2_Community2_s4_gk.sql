CREATE OR ALTER VIEW dbo.v_Community2_CategoryCount
AS

SELECT
    Category,
    COUNT(*) AS TransactionCount
FROM dbo.Planet_Express
WHERE Category IS NOT NULL
GROUP BY Category;
GO