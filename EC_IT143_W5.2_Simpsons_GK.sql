-- ============================================
-- Assignment: 5.2 Final Project
-- Community: Simpsons
-- Student: Godwin Kpodovia
-- ============================================

USE Simpsons;
GO

------------------------------------------------
-- Question 1
-- Author: School Administrator
-- How many students are enrolled in each course?
------------------------------------------------

SELECT
    CourseName,
    COUNT(StudentID) AS StudentCount
FROM dbo.Enrollments
GROUP BY CourseName
ORDER BY StudentCount DESC;
GO

-- Answer:
-- This query counts the number of students enrolled in each course
-- and ranks courses from highest enrollment to lowest enrollment.


------------------------------------------------
-- Question 2
-- Author: Academic Advisor
-- Which students are enrolled in the greatest number of courses?
------------------------------------------------

SELECT
    StudentID,
    COUNT(*) AS CourseCount
FROM dbo.Enrollments
GROUP BY StudentID
ORDER BY CourseCount DESC;
GO

-- Answer:
-- This query identifies students who are enrolled in the largest
-- number of courses.


------------------------------------------------
-- Question 3
-- Author: Human Resources Manager
-- How many family members belong to each department?
------------------------------------------------

SELECT
    Department,
    COUNT(*) AS MemberCount
FROM dbo.Family_Data
GROUP BY Department
ORDER BY MemberCount DESC;
GO

-- Answer:
-- This query counts employees or family members assigned to each
-- department and ranks departments by size.


------------------------------------------------
-- Question 4
-- Author: Financial Analyst
-- What is the average transaction amount by category?
------------------------------------------------

SELECT
    Category,
    AVG(Amount) AS AverageAmount
FROM dbo.Planet_Express
GROUP BY Category
ORDER BY AverageAmount DESC;
GO

-- Answer:
-- This query calculates the average transaction amount for each
-- category and ranks categories from highest to lowest average.