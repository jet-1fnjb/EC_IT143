TRUNCATE TABLE dbo.t_Community2_CategoryCount;
GO

INSERT INTO dbo.t_Community2_CategoryCount
(
    Category,
    TransactionCount
)
SELECT
    Category,
    TransactionCount
FROM dbo.v_Community2_CategoryCount;
GO