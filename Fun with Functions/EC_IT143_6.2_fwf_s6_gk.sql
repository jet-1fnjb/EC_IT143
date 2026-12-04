USE EC_IT143_DA;
GO

SELECT
    ContactName,
    LEFT(ContactName, CHARINDEX(' ', ContactName + ' ') - 1) AS AdHocFirstName,
    dbo.fn_FirstName(ContactName) AS FunctionFirstName
FROM dbo.t_w3_schools_customers;
GO
