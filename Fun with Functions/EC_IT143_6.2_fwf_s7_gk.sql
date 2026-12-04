USE EC_IT143_DA;
GO

WITH cte_results AS
(
    SELECT
        ContactName,

        LEFT(ContactName, CHARINDEX(' ', ContactName + ' ') - 1) AS AdHocFirstName,

        dbo.fn_FirstName(ContactName) AS FunctionFirstName

    FROM dbo.t_w3_schools_customers
)

SELECT *
FROM cte_results
WHERE AdHocFirstName <> FunctionFirstName;
GO
