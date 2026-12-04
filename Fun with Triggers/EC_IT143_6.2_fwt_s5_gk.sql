USE EC_IT143_DA;
GO

UPDATE dbo.t_w3_schools_customers
SET City = 'Seattle Updated'
WHERE CustomerID = 89;
GO

SELECT
    CustomerID,
    CustomerName,
    City,
    LastModifiedDate,
    LastModifiedBy
FROM dbo.t_w3_schools_customers
WHERE CustomerID = 89;
GO