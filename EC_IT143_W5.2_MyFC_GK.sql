-- ============================================
-- Assignment: 5.2 Final Project
-- Community: MyFC
-- Student: Godwin Kpodovia
-- ============================================

USE MyFC;
GO

------------------------------------------------
-- Question 1
-- Author: Club Manager
-- Which players have the highest salaries?
------------------------------------------------

SELECT
    p.f_name,
    p.l_name,
    MAX(f.mtd_salary) AS HighestSalary
FROM dbo.tblPlayerFact f
INNER JOIN dbo.tblPlayerDim p
    ON f.pl_id = p.pl_id
GROUP BY
    p.f_name,
    p.l_name
ORDER BY HighestSalary DESC;
GO

-- Answer:
-- This query identifies the players with the highest salaries and
-- ranks them from highest to lowest salary.

------------------------------------------------
-- Question 2
-- Author: Head Coach
-- Which players have the most salary records?
------------------------------------------------

SELECT
    p.f_name,
    p.l_name,
    COUNT(*) AS RecordCount
FROM dbo.tblPlayerFact f
INNER JOIN dbo.tblPlayerDim p
    ON f.pl_id = p.pl_id
GROUP BY
    p.f_name,
    p.l_name
ORDER BY RecordCount DESC;
GO

-- Answer:
-- This query shows which players appear most frequently in the
-- salary records maintained by the club.

------------------------------------------------
-- Question 3
-- Author: Club Chairman
-- How many players belong to each team?
------------------------------------------------

SELECT
    t.t_code,
    COUNT(*) AS PlayerCount
FROM dbo.tblPlayerDim p
INNER JOIN dbo.tblTeamDim t
    ON p.t_id = t.t_id
GROUP BY
    t.t_code
ORDER BY PlayerCount DESC;
GO

-- Answer:
-- This query counts the number of players assigned to each team
-- and ranks the teams by roster size.

------------------------------------------------
-- Question 4
-- Author: Performance Analyst
-- What is the average salary by team?
------------------------------------------------

SELECT
    t.t_code,
    AVG(f.mtd_salary) AS AverageSalary
FROM dbo.tblPlayerFact f
INNER JOIN dbo.tblPlayerDim p
    ON f.pl_id = p.pl_id
INNER JOIN dbo.tblTeamDim t
    ON p.t_id = t.t_id
GROUP BY
    t.t_code
ORDER BY AverageSalary DESC;
GO

-- Answer:
-- This query calculates the average player salary for each team
-- and ranks teams from the highest average salary to the lowest.