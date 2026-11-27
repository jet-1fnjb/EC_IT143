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
GO