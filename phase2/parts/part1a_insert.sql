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
