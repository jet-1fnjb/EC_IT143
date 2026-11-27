DROP TABLE IF EXISTS dbo.t_Community1_MemberTransactions;
GO

CREATE TABLE dbo.t_Community1_MemberTransactions
(
    Member_Name VARCHAR(100) NOT NULL PRIMARY KEY,
    TransactionCount INT NOT NULL
);
GO