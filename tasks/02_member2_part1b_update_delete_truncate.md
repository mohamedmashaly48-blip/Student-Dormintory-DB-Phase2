# Task 2 – Part 1b: UPDATE, DELETE and TRUNCATE

**Owner:** Member 2 (name: ________)
**File you work in:** `phase2/parts/part1b_update_delete_truncate.sql`
**Branch:** `phase2/member2-part1b`
**Screenshots go in:** `phase2/screenshots/part1_modifying_data/`
**Also:** help Member 1 with the INSERTs.

## What you must deliver

- At least **2 UPDATE** statements, each with a `WHERE`.
- At least **2 DELETE** statements, each with a `WHERE`.
- **One TRUNCATE** on a table **no foreign key references** – use a **copy** of a table.
- Every statement respects the Phase 1 constraints.

## Background you need to explain

| | DELETE | TRUNCATE |
|---|--------|----------|
| Removes | rows, optionally filtered by `WHERE` | **all** rows, no `WHERE` |
| Identity counter | keeps counting | resets to the seed (1) |
| Foreign keys | fine if no child rows depend on the deleted rows | **refused** if any FK references the table, even if it is empty |
| Logging | logs every row | minimal logging, usually faster |

This is the TA's favourite question: **"What is the difference between DELETE and TRUNCATE?"**

## Step-by-step

### UPDATE (2+)

1. Decide what business change you are simulating (for example: a payment is now paid, a maintenance request is finished, a room's rent rises).
2. **Look first:** `SELECT * FROM dbo.<Table> WHERE <condition>;` – make sure it returns exactly the rows you mean.
3. Write the UPDATE with the **same** `WHERE`:

```sql
UPDATE dbo.<Table>
SET    <column> = <new value>
WHERE  <condition>;
```

4. Run the SELECT again to prove the change. Screenshot the before and after.
5. Check the new value is allowed by the constraints. Allowed values: Payments.Status `Paid`/`Pending`/`Overdue`; Maintenance_Requests.Status `Pending`/`In Progress`/`Completed`; Rooms.Monthly_Rent > 0; Room_Assignments.End_Date >= Start_Date.

Ideas that fit our data: set payment 15 from `Pending` to `Paid`; set an `In Progress` maintenance request to `Completed`; raise the rent of one room type.

### DELETE (2+)

1. **Find out who references the row.** The FKs have no cascade, so deleting a parent row that has children fails with `Msg 547`. Delete the children first, or pick rows nobody references.
   - Nothing references `Payments` or `Maintenance_Requests` → safe to delete from.
   - `Room_Assignments` is referenced by `Payments` → only delete assignments that have no payments (assignments 3 and 4 have none).
   - `Student`, `Rooms`, `Staff`, `Buildings` are referenced by other tables → delete only rows with no children.
2. `SELECT` the rows first with the same `WHERE`, then:

```sql
DELETE FROM dbo.<Table>
WHERE  <condition>;
```

3. Re-run the SELECT (now empty) and `SELECT COUNT(*)` to show the row count dropped. Screenshot.
4. Practise inside a transaction so you can undo: `BEGIN TRAN; DELETE …; SELECT …; ROLLBACK;`. **The final script must not leave a transaction open.**

> **A `DELETE` with no `WHERE` wipes the table. Always write the WHERE first.**

### TRUNCATE (1, on a copy)

1. Make a copy (re-runnable):

```sql
DROP TABLE IF EXISTS dbo.Payments_Copy;
SELECT * INTO dbo.Payments_Copy FROM dbo.Payments;   -- copies data, NOT the keys or constraints
SELECT COUNT(*) FROM dbo.Payments_Copy;              -- screenshot: has rows
```

2. Truncate the copy:

```sql
TRUNCATE TABLE dbo.Payments_Copy;
SELECT COUNT(*) FROM dbo.Payments_Copy;              -- screenshot: 0 rows
```

3. (Practice only) Try `TRUNCATE TABLE dbo.Payments;` on the real table. If another table referenced it, you would get an error. Do **not** put it in the final script.
4. Optional: drop the copy at the end (`DROP TABLE dbo.Payments_Copy;`) to keep the database tidy.

## Watch out

- **Other members' queries run on the data you leave behind.** Do **not** delete the rows that make outer joins interesting: the room nobody is assigned to (room 10) and the staff members with no maintenance requests (staff 1, 2 and 6). Prefer deleting a cancelled assignment or a maintenance request.
- Keep your UPDATE/DELETE statements idempotent where possible, so re-running Phase 2 after a fresh Phase 1 gives the same result every time.
- Tell Members 3–6 what you changed.

## Practice drills (the TA may ask these live)

1. Delete a student who has payments. What error? How do you fix it properly?
2. Set every `Overdue` payment back to `Pending`.
3. Delete all `Completed` maintenance requests older than a date you choose.
4. Explain DELETE vs TRUNCATE out loud, using a table of ours.
5. Why does `TRUNCATE TABLE dbo.Student` fail even if you first delete all rows?

## Done when

- [ ] 2+ UPDATE and 2+ DELETE, each with WHERE and commented
- [ ] 1 TRUNCATE on a copy, with a count before and after
- [ ] Screenshots of the before/after for each statement; branch pushed
- [ ] You can explain DELETE vs TRUNCATE without notes
