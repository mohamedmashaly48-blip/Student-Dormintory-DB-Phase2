/* ============================================================
   PART 1a - INSERT          | Owner: Member 1 | Guide: tasks/01_member1_part1a_insert.md
   Required: 5+ rows in EVERY table (parents first), including a multi-row INSERT
   ============================================================ */
/*PHASE 2 SQL query(INSERT Data):
	1)Re-read the schema, Check Columns, Constraints,
	2)clarify parent/child tables, which one filled first
	3)INSERT Data in order using SET IDENTITY_INSERT ON/OFF to manually insert multi-row.

	Insert order (parents first):
	  1. Buildings             (no foreign keys)
	  2. Rooms                 (needs Buildings)
	  3. Student               (no foreign keys)
	  4. Staff                 (no foreign keys)
	  5. Room_Assignments      (needs Student, Rooms)
	  6. Payments              (needs Student, Room_Assignments)
	  7. Maintenance_Requests  (needs Student, Rooms, Staff)

	Every INSERT below is a MULTI-ROW INSERT (many rows in one statement).
	SET IDENTITY_INSERT ON lets us type the ID values ourselves; it is turned OFF
	right after each table.

	I hope everyone have good time, -Mohamed Mohamed Abdelhakeem
*/
USE [Student_Dormitory];
Go

-- 1) BUILDINGS (5 rows) - parent table, no foreign keys
SET IDENTITY_INSERT dbo.Buildings ON;
INSERT dbo.Buildings (Building_Id, Building_Name, Address, Number_of_Floors) VALUES
(1,'Al-Noor Hall', '12 University St, Cairo', 5),
(2,'Al-Salam Hall','14 University St, Cairo', 4),
(3,'Al-Amal Hall', '3 Campus Rd, Giza',       6),
(4,'Al-Nile Hall', '27 Corniche Rd, Giza',    5),
(5,'Al-Waha Hall', '8 Garden St, Cairo',      3);
SET IDENTITY_INSERT dbo.Buildings OFF;
GO

-- 2) ROOMS (10 rows) - needs Buildings (Building_Id 1 to 5)
SET IDENTITY_INSERT dbo.Rooms ON;
INSERT dbo.Rooms (Room_Id, Room_Number, Capacity, Monthly_Rent, Room_Type, Building_Id) VALUES
(1, 101, 2, 2500, 'Double', 1),
(2, 102, 1, 3500, 'Single', 1),
(3, 103, 3, 1800, 'Triple', 1),
(4, 104, 2, 2500, 'Double', 2),
(5, 105, 1, 3500, 'Single', 2),
(6, 106, 3, 1800, 'Triple', 2),
(7, 107, 2, 2600, 'Double', 3),
(8, 108, 1, 3600, 'Single', 3),
(9, 109, 2, 2400, 'Double', 4),
(10,110, 3, 1700, 'Triple', 5);
SET IDENTITY_INSERT dbo.Rooms OFF;
GO

-- 3) STUDENT (10 rows) - parent table, no foreign keys
SET IDENTITY_INSERT dbo.Student ON;
INSERT dbo.Student (Student_Id, First_Name, Last_Name, Email, Phone, Date_of_Birth, Enrollment_Date) VALUES
(1, 'Ahmed',  'Hassan',  'ahmed.hassan@uni.edu',    '01012345678', '2005-03-12', '2024-09-15'),
(2, 'Mohamed','Ali',     'mohamed.ali@uni.edu',     '01123456789', '2004-07-25', '2023-09-17'),
(3, 'Omar',   'Khaled',  'omar.khaled@uni.edu',     '01234567890', '2005-11-03', '2024-09-15'),
(4, 'Mariam', 'Mahmoud', 'mariam.mahmoud@uni.edu',  '01509876543', '2006-01-19', '2025-09-14'),
(5, 'Mostafa','Ibrahim', 'mostafa.ibrahim@uni.edu', '01098765432', '2004-05-30', '2023-09-17'),
(6, 'Mahmoud','Saeed',   'mahmoud.saeed@uni.edu',   '01187654321', '2005-09-08', '2024-09-15'),
(7, 'Salma',  'Adel',    'salma.adel@uni.edu',      '01276543210', '2006-04-14', '2025-09-14'),
(8, 'Hossam', 'Nabil',   'hossam.nabil@uni.edu',    '01055512345', '2005-12-22', '2024-09-15'),
(9, 'Nour',   'Samir',   'nour.samir@uni.edu',      '01166677788', '2006-06-02', '2025-09-14'),
(10,'Ziad',   'Mostafa', 'ziad.mostafa@uni.edu',    '01299900011', '2004-10-17', '2023-09-17');
SET IDENTITY_INSERT dbo.Student OFF;
GO

-- 4) STAFF (6 rows) - parent table, no foreign keys
SET IDENTITY_INSERT dbo.Staff ON;
INSERT dbo.Staff (Staff_Id, First_Name, Last_Name, Role, Phone) VALUES
(1,'Hatem',  'Salah',       'Dormitory Manager',       '01001112223'),
(2,'Mona',   'Fawzy',       'Receptionist',            '01102223334'),
(3,'Samir',  'Abdelrahman', 'Security Guard',          '01203334445'),
(4,'Fatma',  'Zaki',        'Housekeeping Supervisor', '01504445556'),
(5,'Ibrahim','Shaker',      'Maintenance Technician',  '01005556667'),
(6,'Heba',   'Mansour',     'Accountant',              '01106667778');
SET IDENTITY_INSERT dbo.Staff OFF;
GO

-- 5) ROOM_ASSIGNMENTS (14 rows) - needs Student (1-10) and Rooms (1-10)
SET IDENTITY_INSERT dbo.Room_Assignments ON;
INSERT dbo.Room_Assignments (Assignment_Id, Start_Date, End_Date, Status, Student_Id, Room_Id) VALUES
(1,  '2025-09-20', '2026-06-30', 'Completed', 1, 3),
(2,  '2025-09-20', '2026-06-30', 'Completed', 2, 5),
(3,  '2025-09-20', '2026-06-30', 'Completed', 4, 8),
(4,  '2026-09-20', '2026-09-25', 'Cancelled', 9, 6),
(5,  '2026-09-20', '2027-06-30', 'Active',    1, 1),
(6,  '2026-09-20', '2027-06-30', 'Active',    3, 1),
(7,  '2026-09-20', '2027-06-30', 'Active',    2, 2),
(8,  '2026-09-20', '2027-06-30', 'Active',    5, 4),
(9,  '2026-09-20', '2027-06-30', 'Active',    6, 4),
(10, '2026-09-20', '2027-06-30', 'Active',    8, 5),
(11, '2026-09-20', '2027-06-30', 'Active',   10, 3),
(12, '2026-09-20', '2027-06-30', 'Active',    4, 7),
(13, '2026-09-20', '2027-06-30', 'Active',    7, 7),
(14, '2026-09-26', '2027-06-30', 'Active',    9, 9);
SET IDENTITY_INSERT dbo.Room_Assignments OFF;
GO

-- 6) PAYMENTS (18 rows) - needs Student and Room_Assignments (1-14)
SET IDENTITY_INSERT dbo.Payments ON;
INSERT dbo.Payments (Payment_Id, Amount, Payment_Date, Payment_Month, Status, Student_Id, Assignment_Id) VALUES
(1,  2500, '2026-09-22', '2026-09-01', 'Paid',    1,  5),
(2,  2500, '2026-09-23', '2026-09-01', 'Paid',    3,  6),
(3,  3500, '2026-09-21', '2026-09-01', 'Paid',    2,  7),
(4,  2500, '2026-09-25', '2026-09-01', 'Paid',    5,  8),
(5,  2500, '2026-09-28', '2026-09-01', 'Paid',    6,  9),
(6,  3500, '2026-09-24', '2026-09-01', 'Paid',    8,  10),
(7,  1800, '2026-09-22', '2026-09-01', 'Paid',    10, 11),
(8,  2600, '2026-09-27', '2026-09-01', 'Paid',    4,  12),
(9,  2600, '2026-09-27', '2026-09-01', 'Paid',    7,  13),
(10, 2400, '2026-09-30', '2026-09-01', 'Paid',    9,  14),
(11, 2500, '2026-10-03', '2026-10-01', 'Paid',    1,  5),
(12, 3500, '2026-10-02', '2026-10-01', 'Paid',    2,  7),
(13, 2500, '2026-10-04', '2026-10-01', 'Paid',    5,  8),
(14, 2500, '2026-10-05', '2026-10-01', 'Overdue', 6,  9),
(15, 3500, '2026-10-20', '2026-10-01', 'Pending', 8,  10),
(16, 1800, '2026-10-06', '2026-10-01', 'Paid',    10, 11),
(17, 1800, '2026-05-02', '2026-05-01', 'Paid',    1,  1),
(18, 3500, '2026-05-03', '2026-05-01', 'Paid',    2,  2);
SET IDENTITY_INSERT dbo.Payments OFF;
GO

-- 7) MAINTENANCE_REQUESTS (10 rows) - needs Student, Rooms and Staff
SET IDENTITY_INSERT dbo.Maintenance_Requests ON;
INSERT dbo.Maintenance_Requests (Request_Id, Description, Request_Date, Status, Student_Id, Room_Id, Staff_Id) VALUES
(1,  'Air conditioner is not cooling',     '2026-09-28', 'Completed',   1,  1, 5),
(2,  'Leaking tap in the bathroom',        '2026-10-01', 'Completed',   2,  2, 5),
(3,  'Broken window latch',                '2026-10-05', 'In Progress', 5,  4, 5),
(4,  'Light bulb needs replacement',       '2026-10-07', 'Completed',   3,  1, 5),
(5,  'Room needs deep cleaning',           '2026-10-09', 'Completed',   8,  5, 4),
(6,  'Door lock is jammed',                '2026-10-12', 'In Progress', 4,  7, 5),
(7,  'Wi-Fi is not working in the room',   '2026-10-14', 'Pending',     10, 3, 5),
(8,  'Water heater is not working',        '2026-10-16', 'Pending',     6,  4, 5),
(9,  'Lost room key, needs a replacement', '2026-10-17', 'Pending',     9,  9, 3),
(10, 'Broken wardrobe door',               '2026-10-18', 'Pending',     7,  7, 5);
SET IDENTITY_INSERT dbo.Maintenance_Requests OFF;
GO

-- CHECK: show every table (use these for the screenshots)
-- Expected rows: Buildings 5, Rooms 10, Student 10, Staff 6,
--                Room_Assignments 14, Payments 18, Maintenance_Requests 10

USE [Student_Dormitory];
Go

SELECT * FROM dbo.Buildings;
SELECT * FROM dbo.Rooms;
SELECT * FROM dbo.Student;
SELECT * FROM dbo.Staff;
SELECT * FROM dbo.Room_Assignments;
SELECT * FROM dbo.Payments;
SELECT * FROM dbo.Maintenance_Requests;
GO
/* ============================================================
   PART 1b - UPDATE, DELETE, TRUNCATE | Owner: Member 2 | Guide: tasks/02_member2_part1b_update_delete_truncate.md
   Required: 2+ UPDATE and 2+ DELETE (each with WHERE);
             1 TRUNCATE on a table NOT referenced by any foreign key (a copy of a table)
   ============================================================ */
USE [Student_Dormitory];
GO

-- 1b.1 UPDATE #1
SELECT Payment_Id, Status, Payment_Date FROM dbo.Payments WHERE Payment_Id = 15;

UPDATE dbo.Payments

SET    Status = 'Paid', Payment_Date = '2026-10-21'

WHERE  Payment_Id = 15
	OR Payment_Id = 17;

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
/* ============================================================
   PART 2 - SELECT & SUBQUERIES | Owner: Member 3 | Guide: tasks/03_member3_part2_select_subqueries.md
   Required: 3+ queries with column/table aliases, WHERE (AND/OR, LIKE, IN or BETWEEN),
             ORDER BY (both ASC and DESC); 1+ subquery
   ============================================================ */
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
/* ============================================================
   PART 3 - JOINS | Owner: Member 4 | Guide: tasks/04_member4_part3_joins.md
   Required: INNER, LEFT, RIGHT, FULL OUTER (one query each); 1+ query joining 3 tables
   ============================================================ */
USE [Student_Dormitory];
GO

-- 3.1 INNER JOIN
-- Show only the students who have an active room assignment.
-- Students without a matching assignment don't appear at all.
SELECT
    s.Student_Id AS [Student ID],
    s.First_Name + ' ' + s.Last_Name AS [Student],
    ra.Start_Date AS [Start Date],
    ra.End_Date AS [End Date],
    ra.Status AS [Status]
FROM Student AS s
INNER JOIN Room_Assignments AS ra
    ON s.Student_Id = ra.Student_Id
WHERE ra.Status = 'Active'
ORDER BY s.Last_Name ASC;

-- 3.2 LEFT JOIN
-- Show ALL students, plus their unpaid payments (Pending / Overdue) if they have any.
-- If a student has nothing unpaid, the payment columns are just NULL.
SELECT
    s.Student_Id AS [Student ID],
    s.First_Name + ' ' + s.Last_Name AS [Student],
    p.Payment_Id AS [Payment ID],
    p.Amount AS [Amount],
    p.Status AS [Payment Status]
FROM Student AS s
LEFT JOIN Payments AS p
    ON s.Student_Id = p.Student_Id
   AND p.Status IN ('Pending', 'Overdue')
ORDER BY s.Student_Id ASC;

-- 3.3 RIGHT JOIN
-- Show ALL staff members and the maintenance requests assigned to them.
-- Staff who have no requests still show up with NULL in the request columns.
SELECT
    st.Staff_Id AS [Staff ID],
    st.First_Name + ' ' + st.Last_Name AS [Staff Member],
    st.Role AS [Role],
    mr.Request_Id AS [Request ID],
    mr.Description AS [Description],
    mr.Status AS [Request Status]
FROM Maintenance_Requests AS mr
RIGHT JOIN Staff AS st
    ON mr.Staff_Id = st.Staff_Id
ORDER BY st.Staff_Id ASC;

-- 3.4 FULL OUTER JOIN
-- Show ALL rooms and ALL assignments, matched together when possible.
-- A room that was never assigned has NULL on the assignment side.
SELECT
    r.Room_Id AS [Room ID],
    r.Room_Number AS [Room No.],
    r.Room_Type AS [Type],
    ra.Assignment_Id AS [Assignment ID],
    ra.Student_Id AS [Student ID],
    ra.Status AS [Assignment Status]
FROM Rooms AS r
FULL OUTER JOIN Room_Assignments AS ra
    ON r.Room_Id = ra.Room_Id
ORDER BY r.Room_Number ASC;

-- 3.5 Join of 3 tables
-- Who lives in which room right now (Student + Room_Assignments + Rooms).
SELECT
    s.First_Name + ' ' + s.Last_Name AS [Student],
    r.Room_Number AS [Room No.],
    r.Room_Type AS [Type],
    r.Monthly_Rent AS [Monthly Rent],
    ra.Start_Date AS [Start Date]
FROM Student AS s
INNER JOIN Room_Assignments AS ra
    ON s.Student_Id = ra.Student_Id
INNER JOIN Rooms AS r
    ON ra.Room_Id = r.Room_Id
WHERE ra.Status = 'Active'
ORDER BY r.Room_Number ASC, s.Last_Name ASC;
GO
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
