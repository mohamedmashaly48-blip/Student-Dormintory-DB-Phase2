/* ============================================================
   PART 5 - VIEWS | Owner: Member 6 | Guide: tasks/06_member6_part5_views_and_coordination.md
   Required: 2+ views (one on a single table, one with JOIN or GROUP BY),
             SELECT from them, then DROP one
   ============================================================ */
USE [Student_Dormitory];
GO

-- 5.1 View on a single table  (CREATE VIEW must be the first statement in its batch -> keep the GO above)
-- A view is a saved SELECT query that can be used like a table.
-- This one shows the price list of the rooms.
CREATE VIEW dbo.vw_Room_Prices AS
SELECT Room_Id,
       Room_Number,
       Room_Type,
       Capacity,
       Monthly_Rent
FROM dbo.Rooms;
GO

-- 5.2 View using JOIN or GROUP BY
-- Joins 3 tables to show who lives in which room right now.
CREATE VIEW dbo.vw_Active_Residents AS
SELECT s.Student_Id,
       s.First_Name + ' ' + s.Last_Name AS Student,
       r.Room_Number,
       r.Room_Type,
       ra.Start_Date,
       ra.End_Date
FROM dbo.Student AS s
INNER JOIN dbo.Room_Assignments AS ra
    ON s.Student_Id = ra.Student_Id
INNER JOIN dbo.Rooms AS r
    ON ra.Room_Id = r.Room_Id
WHERE ra.Status = 'Active';
GO

-- 5.3 SELECT from each view
-- ORDER BY is written here, because a view does not guarantee any order.
SELECT * FROM dbo.vw_Room_Prices
ORDER BY Monthly_Rent DESC;

SELECT * FROM dbo.vw_Active_Residents
ORDER BY Room_Number ASC;
GO

-- 5.4 DROP one view
-- Removes only the saved query. The data in the Rooms table is not deleted.
DROP VIEW dbo.vw_Room_Prices;
GO
