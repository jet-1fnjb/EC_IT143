CREATE OR ALTER PROCEDURE dbo.p_LoadCommunity2CategoryCount
AS
BEGIN

    TRUNCATE TABLE dbo.t_Community2_CategoryCount;

    INSERT INTO dbo.t_Community2_CategoryCount
    (
        Category,
        TransactionCount
    )
    SELECT
        Category,
        TransactionCount
    FROM dbo.v_Community2_CategoryCount;

END;
GO