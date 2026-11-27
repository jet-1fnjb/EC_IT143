CREATE OR ALTER PROCEDURE dbo.p_LoadCommunity1MemberTransactions
AS
BEGIN

    TRUNCATE TABLE dbo.t_Community1_MemberTransactions;

    INSERT INTO dbo.t_Community1_MemberTransactions
    (
        Member_Name,
        TransactionCount
    )
    SELECT
        Member_Name,
        TransactionCount
    FROM dbo.v_Community1_MemberTransactions;

END;
GO