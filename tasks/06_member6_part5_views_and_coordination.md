# Task 6 – Part 5: Views, plus team coordinator

**Owner:** Member 6 (name: ________)
**File you work in:** `phase2/parts/part5_views.sql`
**Branch:** `phase2/member6-part5`
**Screenshots go in:** `phase2/screenshots/part5_views/`

This task has two jobs: **(A) the views** and **(B) coordinating the team** – merging everything into one commented script, running it from scratch, collecting screenshots and filling in the cover sheet.

---

## A. Views

### What you must deliver

- At least **2 views**: one on a **single table**, one that uses a **JOIN or GROUP BY**.
- **SELECT** from each view.
- **DROP** one of the views.

### Background you need to explain

A **view** is a saved SELECT query that behaves like a virtual table. It stores no data of its own; each time you query it, SQL Server runs the saved SELECT. Views are used to simplify complex queries, to hide columns (for example, show students without their phone numbers) and to give different users different "windows" onto the data.

### Step-by-step

1. **Design the views.** Ideas:
   - single table: active room assignments, or unpaid payments (`Status` in `Pending`/`Overdue`)
   - JOIN: each student with their room and building
   - GROUP BY: total paid per student, or number of requests per staff member
2. **Test the SELECT first** as a normal query. Only wrap it in a view when it returns what you want.
3. **Create the view:**

```sql
GO
CREATE VIEW dbo.vw_<Name>
AS
    SELECT <columns>
    FROM   dbo.<Table>
    WHERE  <condition>;
GO
```

   `CREATE VIEW` must be the **first statement in its batch**, hence the `GO` before it.
4. **Use the view:** `SELECT * FROM dbo.vw_<Name>;` – you can add `WHERE` and `ORDER BY` on top. Screenshot each.
5. **Drop one view:**

```sql
DROP VIEW dbo.vw_<Name>;
SELECT * FROM dbo.vw_<Name>;   -- fails now: "Invalid object name" – screenshot to prove it is gone
```

   The failing SELECT is a proof screenshot, so keep it commented out in the final script (otherwise the script ends with an error).
6. **Make the script re-runnable:** put `DROP VIEW IF EXISTS dbo.vw_<Name>;` before each `CREATE VIEW`.
7. Comment each view and screenshot: `part5_view_single_table.png`, `part5_view_join.png`, `part5_select_from_views.png`, `part5_drop_view.png`.

### Watch out

- A view with a JOIN cannot have two output columns with the same name (`Student_Id` from two tables) – alias them.
- `ORDER BY` inside a view is not allowed unless you also use `TOP`; sort when you select from the view instead.
- A view over `GROUP BY` must name its aggregate columns (`AS [Total Paid]`).
- Dropping a view does **not** delete any data.

### Practice drills (the TA may ask these live)

1. Create a view of students with their email only (no phone), then select from it.
2. Create a view of rooms above a given rent, then drop it.
3. Why can't a view start in the middle of a batch? What does `GO` do?
4. Explain how a view differs from a table.
5. Update through a view: does it change the base table? (Try it on a simple one-table view.)

---

## B. Coordinator duties

### 1. Before the team starts
- [ ] Create the GitHub repo from this skeleton and invite all members.
- [ ] Fill in the member names in `tasks/README.md` and the main `README.md`.
- [ ] Make sure everyone can run Phase 1 on their own PC (the folder `C:\mohamed quiz\Team Project` must exist, or the 3 `FILENAME` paths must be edited).

### 2. While the team works
- [ ] Review each pull request: runs without errors, commented, constraints respected, screenshot included.
- [ ] Watch for data collisions: Member 2's UPDATE/DELETE changes data that Members 3–5 query. Re-test their files after Part 1b lands.
- [ ] Remind everyone about the individual discussion (Monday 14-12-2026, 9:15 AM).

### 3. Merge into one script
Each part file already starts with `USE [Student_Dormitory]; GO`, so you can concatenate them in order. From the repo root:

**Git Bash / Linux / macOS**
```bash
cat phase2/parts/*.sql > phase2/Phase2_Queries.sql
```

**Windows PowerShell**
```powershell
Get-Content phase2\parts\*.sql | Set-Content -Encoding UTF8 phase2\Phase2_Queries.sql
```

The file names sort in the right order (`00_header`, `part1a`, `part1b`, `part2` … `part5`). Never edit `Phase2_Queries.sql` by hand; fix the part file and merge again.

### 4. Run it from scratch
1. In SSMS: run `phase1/01_create_database_and_tables.sql`.
2. Open `phase2/Phase2_Queries.sql` and run the **whole file**.
3. Fix every error (usually order problems or a deleted row another query needs) in the relevant part file, then merge and repeat from step 1 until it runs clean.

### 5. Collect screenshots
- [ ] Each part folder in `phase2/screenshots/` has a screenshot for **every** query (query text + result visible).
- [ ] File names follow `partN_what-it-shows.png`.
- [ ] Compare with the requirement table in `tasks/README.md` – nothing missing.

### 6. Cover sheet
- [ ] Fill in the team members' names (in Arabic) and IDs, as the sheet requires.
- [ ] Keep the filled cover sheet **out of a public repo** (it has real names and IDs). If the repo must be public, keep it local or in a private place.

### 7. Final check (day before)
- [ ] `Phase2_Queries.sql` is one commented script organized by Part 1–5.
- [ ] Every checkbox in the main README checklist is ticked.
- [ ] Tag the final version: `git tag phase2-final && git push --tags`.
- [ ] Hold a 30-minute mock discussion: swap the practice drills between members.

## Done when

- [ ] 2+ views (single-table + JOIN/GROUP BY), selected from, one dropped
- [ ] Merged `Phase2_Queries.sql` runs clean after a fresh Phase 1
- [ ] All screenshots collected and named; cover sheet filled
- [ ] Team has practised the discussion
