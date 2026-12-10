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
