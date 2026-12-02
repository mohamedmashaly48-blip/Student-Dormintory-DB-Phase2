# Task 1 – Part 1a: INSERT data

**Owner:** Member 1 (name: ________)
**File you work in:** `phase2/parts/part1a_insert.sql`
**Branch:** `phase2/member1-part1a`
**Screenshots go in:** `phase2/screenshots/part1_modifying_data/`

> This is the biggest job and **everyone else depends on it**: nobody can test a query until the tables have data. Finish a first working version early and push it.

## What you must deliver

- At least **5 rows in every one of the 7 tables**.
- Parent tables are filled **before** child tables.
- At least one **multi-row INSERT** (many rows in a single statement).
- Every row must respect the Phase 1 constraints.

> **Current status:** a full draft is already in `part1a_insert.sql` (every table, every INSERT multi-row, expected counts: Buildings 5, Rooms 10, Student 10, Staff 6, Room_Assignments 14, Payments 18, Maintenance_Requests 10). Your job is to **verify it, understand every line of it** (the TA can ask you to write a new INSERT live) and take the screenshots. The steps below explain how it was built so you can redo it from scratch.

## Background you need to explain

- **Parent / child tables.** A foreign key forces the parent row to exist first. If you insert a child before its parent you get `Msg 547 – FOREIGN KEY constraint conflict`.
- **IDENTITY columns.** Every ID is `IDENTITY(1,1)`, so SQL Server numbers rows itself and refuses explicit ID values (`Msg 544`) unless you run `SET IDENTITY_INSERT <table> ON`. Only one table can have it ON at a time, and you must list the column names explicitly.
- **Multi-row INSERT.** One `INSERT … VALUES (…),(…),(…);` instead of one statement per row.

## Step-by-step

**1. Re-read the schema.** Open `phase1/01_create_database_and_tables.sql` (or the ERD in `erd/`). For each table write down: columns, `NOT NULL`, defaults, `UNIQUE`, `CHECK`, foreign keys.

**2. Decide the insert order (parents first).**

| Order | Table | Needs first |
|-------|-------|-------------|
| 1 | Buildings | – |
| 2 | Rooms | Buildings |
| 3 | Student | – |
| 4 | Staff | – |
| 5 | Room_Assignments | Student, Rooms |
| 6 | Payments | Student, Room_Assignments |
| 7 | Maintenance_Requests | Student, Rooms, Staff |

**3. Write each table's INSERT** – template (explicit IDs):

```sql
SET IDENTITY_INSERT dbo.<Table> ON;
INSERT dbo.<Table> (<Id_Column>, <col2>, <col3>) VALUES
(1, <v>, <v>),
(2, <v>, <v>),
(3, <v>, <v>),
(4, <v>, <v>),
(5, <v>, <v>);
SET IDENTITY_INSERT dbo.<Table> OFF;
GO
```

Or let SQL Server number the rows – leave the ID column out and do **not** use `IDENTITY_INSERT`:

```sql
INSERT dbo.Staff (First_Name, Last_Name, Role, Phone) VALUES ('…','…','…','…'), ('…','…','…','…');
```

**4. Check every value against the constraints** before you run it:

- Student: `Email` matches `%_@_%._%` and is unique; `Phone` is unique; `Enrollment_Date` is after `Date_of_Birth`.
- Rooms: `Capacity` 1–6; `Monthly_Rent` > 0; `Room_Type` is `Single`, `Double` or `Triple`; the pair (Building_Id, Room_Number) is unique.
- Room_Assignments: `End_Date >= Start_Date`; `Status` is `Active`, `Completed` or `Cancelled`.
- Payments: `Amount` > 0; `Status` is `Paid`, `Pending` or `Overdue`.
- Maintenance_Requests: `Status` is `Pending`, `In Progress` or `Completed`.
- Every foreign key value already exists in its parent table.

**5. Run it in order and verify.** After each table: `SELECT COUNT(*) FROM dbo.<Table>;` – at least 5. At the end run the 7 `SELECT * FROM …` lines at the bottom of the file.

**6. Break it on purpose (practice – do not leave these in the script).** Try one insert that violates each kind of constraint and read the error message, so you can explain it to the TA:

- duplicate `Email` → `UNIQUE` violation
- `Room_Type = 'Villa'` → `CHECK` violation
- a `Room_Assignments` row with `Student_Id = 99` → `FOREIGN KEY` violation

**7. Screenshots.** One per table (query + result): `part1_insert_buildings.png`, `part1_insert_rooms.png`, … `part1_insert_maintenance_requests.png`.

**8. Push early** and tell the team the data is ready.

## Watch out

- Running the script twice fails (duplicate keys). To start over, re-run the Phase 1 script first (it drops and recreates the database).
- Tell Member 2 (UPDATE/DELETE) and Members 4–5 if you change the data: their queries depend on it.
- Keep some "interesting" rows: a room nobody is assigned to, staff with no maintenance requests, `Pending`/`Overdue` payments. They make the join and HAVING queries meaningful.

## Practice drills (the TA may ask these live)

1. Insert 2 new students in one statement without using `IDENTITY_INSERT`.
2. Insert a payment for a student who has no room assignment. What happens, and why?
3. Insert a room with `Capacity = 7`. What error, and which constraint name appears?
4. Why can't you insert into `Room_Assignments` before `Rooms`?
5. What does `SET IDENTITY_INSERT … ON` do, and why must you list the columns?

## Done when

- [ ] All 7 tables have 5+ rows, parents inserted first
- [ ] At least one multi-row INSERT, and every statement runs with no errors on a fresh database
- [ ] Every INSERT is commented
- [ ] 7 screenshots saved and the branch pushed
