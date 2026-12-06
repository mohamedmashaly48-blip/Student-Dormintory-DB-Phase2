/* 
PART 1b - UPDATE, DELETE, TRUNCATE | Owner: Member 2 | Guide: tasks/02_member2_part1b_update_delete_truncate.md
Required: 2+ UPDATE and 2+ DELETE (each with WHERE);
1 TRUNCATE on a table NOT referenced by any foreign key (a copy of a table)
*/
USE [Student_Dormitory];
GO

-- 1b.1 UPDATE #1  (what it changes and why)

SELECT Payment_Id, Status, Payment_Date FROM dbo.Payments WHERE Payment_Id = 15;

UPDATE dbo.Payments

SET    Status = 'Paid', Payment_Date = '2026-10-21'

WHERE  Payment_Id = 15;

SELECT Payment_Id, Status, Payment_Date FROM dbo.Payments WHERE Payment_Id = 15;


-- 1b.2 UPDATE #2

SELECT Request_Id, Status FROM dbo.Maintenance_Requests WHERE Request_Id = 7;

UPDATE dbo.Maintenance_Requests

SET    Status = 'In Progress'

WHERE  Request_Id = 7;

SELECT Request_Id, Status FROM dbo.Maintenance_Requests WHERE Request_Id = 7;
GO

-- 1b.3 DELETE #1  (remember the foreign keys: child rows first)

SELECT Assignment_Id, Status FROM dbo.Room_Assignments WHERE Status = 'Cancelled';

DELETE FROM dbo.Room_Assignments WHERE Status = 'Cancelled';

SELECT COUNT(*) AS Remaining_Assignments FROM dbo.Room_Assignments;



-- 1b.4 DELETE #2

SELECT Staff_Id, Role FROM dbo.Staff WHERE Role = 'Receptionist';

DELETE FROM dbo.Staff WHERE Role = 'Receptionist';

SELECT COUNT(*) AS Remaining_Staff FROM dbo.Staff;
GO

-- 1b.5 TRUNCATE on a COPY of a table (make the copy, truncate it, show it is empty)

DROP TABLE IF EXISTS dbo.Student_Copy;
SELECT * INTO dbo.Student_Copy FROM dbo.Student;

SELECT COUNT(*) AS Before_Truncate FROM dbo.Student_Copy;

TRUNCATE TABLE dbo.Student_Copy;

SELECT COUNT(*) AS After_Truncate FROM dbo.Student_Copy;

SELECT COUNT(*) AS Student_Rows FROM dbo.Student;
GO

GO
