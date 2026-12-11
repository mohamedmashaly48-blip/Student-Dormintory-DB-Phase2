/* ============================================================
   PART 4 - AGGREGATION & GROUPING | Owner: Member 5 | Guide: tasks/05_member5_part4_aggregation_grouping.md
   Required: COUNT, SUM, AVG, MAX, MIN (each at least once); 1+ GROUP BY; 1+ HAVING
   ============================================================ */
USE [Student_Dormitory];
GO

-- 4.1 COUNT
-- Total number of students.
SELECT COUNT(*) AS Total_Students
FROM dbo.Student;

-- 4.2 SUM
-- Total money collected from paid payments.
SELECT SUM(Amount) AS Total_Paid_Amount
FROM dbo.Payments
WHERE Status = 'Paid';

-- 4.3 AVG
-- Average monthly rent of all rooms.
SELECT AVG(Monthly_Rent) AS Average_Rent
FROM dbo.Rooms;

-- 4.4 MAX and MIN
-- Most expensive and cheapest monthly rent.
SELECT MAX(Monthly_Rent) AS Highest_Rent,
       MIN(Monthly_Rent) AS Lowest_Rent
FROM dbo.Rooms;

-- 4.5 GROUP BY
-- Number of rooms and total capacity for each room type.
SELECT Room_Type,
       COUNT(*) AS Number_of_Rooms,
       SUM(Capacity) AS Total_Capacity
FROM dbo.Rooms
GROUP BY Room_Type
ORDER BY Number_of_Rooms DESC;

-- 4.6 GROUP BY + HAVING
-- Students who paid more than 4000 in total.
-- WHERE filters rows before grouping, HAVING filters the groups after it.
SELECT s.Student_Id,
       s.First_Name + ' ' + s.Last_Name AS Student,
       COUNT(p.Payment_Id) AS Number_of_Payments,
       SUM(p.Amount) AS Total_Paid
FROM dbo.Student AS s
INNER JOIN dbo.Payments AS p
    ON s.Student_Id = p.Student_Id
WHERE p.Status = 'Paid'
GROUP BY s.Student_Id, s.First_Name, s.Last_Name
HAVING SUM(p.Amount) > 4000
ORDER BY Total_Paid DESC;
GO
/* ============================================================
   PART 5 - VIEWS | Owner: Member 6 | Guide: tasks/06_member6_part5_views_and_coordination.md
   Required: 2+ views (one on a single table, one with JOIN or GROUP BY),
             SELECT from them, then DROP one
   ============================================================ */
USE [Student_Dormitory];
GO
