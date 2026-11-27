SELECT
    Member_Name,
    COUNT(*) AS TransactionCount
FROM dbo.FBS_Viza_Costmo
GROUP BY Member_Name;