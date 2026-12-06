/*
PART 2 - SELECT & SUBQUERIES | Owner: Member 3 | Guide: tasks/03_member3_part2_select_subqueries.md
Required: 3+ queries with column/table aliases, WHERE (AND/OR, LIKE, IN or BETWEEN),
ORDER BY (both ASC and DESC); 1+ subquery
*/
USE [Student_Dormitory];
GO

-- 2.1 Query 1 (aliases + WHERE + ORDER BY)
-- Students whose first name starts with 'A' or 'M', or who have a university email,
-- enrolled since 2024, newest enrollment first.
SELECT
	s.Student_Id                          AS [Student_ID],
    s.First_Name + ' ' + s.Last_Name      AS [Full Name],
    s.Email                               AS [Email],
    s.Enrollment_Date                     AS [Enrolled On]
FROM Student AS s
WHERE (s.First_Name LIKE 'A%' OR s.First_Name LIKE 'M%' OR s.Email LIKE '%@%.edu%')
	AND s.Enrollment_Date >= '2024-09-15'
	ORDER BY s.Enrollment_Date DESC;
-- 2.2 Query 2
/* Rooms of selected types within a rent range
,with their building, cheapest first. */
SELECT
	b.Building_Name     AS [Building],
	r.Room_Number       AS [Room_No.],
	r.Room_Type         AS [Type],
	r.Capacity             AS [Capacity],
    r.Monthly_Rent         AS [Monthly Rent]
FROM Rooms AS r
JOIN Buildings AS b
	ON b.Building_Id = r.Building_Id
WHERE r.Room_Type IN('single', 'double')
	AND r.Monthly_Rent Between 1000 AND 5000
ORDER BY r.Monthly_Rent ASC, b.Building_Name ASC;
GO

-- 2.3 Query 3
-- Payments that are still pending or late, with the student's name,
-- highest amount first.
SELECT
    p.Payment_Id                         AS [Payment ID],
    s.First_Name + ' ' + s.Last_Name     AS [Student],
    p.Amount                             AS [Amount],
    p.Payment_Month                      AS [For Month],
    p.Status                             AS [Status]
FROM Payments AS p
JOIN Student AS s
    ON s.Student_Id = p.Student_Id
WHERE p.Status IN ('Pending', 'Late')
   OR (p.Status = 'Paid' AND p.Amount > 3000)
ORDER BY p.Amount DESC, s.Last_Name ASC;
	

-- 2.4 Subquery
-- Rooms whose monthly rent is above the average rent of all rooms.
SELECT
    r.Room_Id          AS [Room ID],
    r.Room_Number      AS [Room No.],
    r.Room_Type        AS [Type],
    r.Monthly_Rent     AS [Monthly Rent]
FROM Rooms AS r
WHERE r.Monthly_Rent > (SELECT AVG(r2.Monthly_Rent) FROM Rooms AS r2)
ORDER BY r.Monthly_Rent DESC;
GO
