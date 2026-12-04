USE EC_IT143_DA;
GO

DROP TABLE IF EXISTS dbo.t_w3_schools_customers;
GO

SELECT *
INTO dbo.t_w3_schools_customers
FROM dbo.v_w3_schools_customers;
GO