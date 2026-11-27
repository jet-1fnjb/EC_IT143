SELECT
    Category,
    COUNT(*) AS TransactionCount
FROM dbo.Planet_Express
GROUP BY Category;