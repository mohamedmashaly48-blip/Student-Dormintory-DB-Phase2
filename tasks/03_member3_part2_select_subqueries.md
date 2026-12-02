# Task 3 – Part 2: SELECT queries and subqueries

**Owner:** Member 3 (name: ________)
**File you work in:** `phase2/parts/part2_select_subqueries.sql`
**Branch:** `phase2/member3-part2`
**Screenshots go in:** `phase2/screenshots/part2_select_subqueries/`

## What you must deliver

- At least **3 SELECT queries** that use:
  - **column aliases** and **table aliases**
  - `WHERE` with `AND` / `OR`, and at least one of `LIKE`, `IN` or `BETWEEN`
  - `ORDER BY` – **both** `ASC` and `DESC` must appear across your queries
- At least **1 subquery**.

## Background you need to explain

- **Alias:** a temporary name. `AS [Full Name]` renames an output column; `FROM dbo.Student AS s` gives the table a short name.
- **WHERE operators:** `AND` (both true), `OR` (either true), `IN (a, b)` (matches any in the list), `BETWEEN a AND b` (inclusive of both ends), `LIKE` with `%` (any number of characters) and `_` (exactly one character).
- **ORDER BY:** `ASC` is the default (smallest first); `DESC` is largest first. You can sort by several columns.
- **Subquery:** a SELECT inside another query. With `>`, `=`, `<` it must return **one value**; with `IN` it may return a list.

## Step-by-step

**1. Set up.** Run Phase 1 and `part1a` so the tables have data. Open a new query window on `Student_Dormitory`.

**2. Learn the columns.** `SELECT TOP 5 * FROM dbo.<Table>` for each table you plan to use.

**3. Write Query 1 – aliases + WHERE + ORDER BY ASC.**

```sql
SELECT s.First_Name AS [First Name],
       s.Last_Name  AS [Last Name],
       s.Email
FROM   dbo.Student AS s
WHERE  <condition using LIKE, AND/OR>
ORDER BY s.Last_Name ASC;
```

**4. Write Query 2 – a different filter and ORDER BY DESC.** Use `BETWEEN` for a number or date range:

```sql
SELECT r.Room_Number AS [Room], r.Room_Type AS [Type], r.Monthly_Rent AS [Rent]
FROM   dbo.Rooms AS r
WHERE  r.Monthly_Rent BETWEEN <low> AND <high>
ORDER BY r.Monthly_Rent DESC;
```

**5. Write Query 3 – use `IN` and `AND`/`OR`**, for example filtering `Payments.Status IN ('Overdue','Pending')`, or maintenance requests by status.

**6. Write the subquery** – pick one form and be ready to explain it:

```sql
-- scalar subquery: compare to a single computed value
SELECT <columns> FROM dbo.Rooms WHERE Monthly_Rent > (SELECT AVG(Monthly_Rent) FROM dbo.Rooms);

-- IN subquery: match against a list produced by another query
SELECT <columns> FROM dbo.Student WHERE Student_Id IN (SELECT Student_Id FROM dbo.Maintenance_Requests WHERE Status = 'Pending');
```

**7. Check the results by eye.** Does each row really satisfy the WHERE? Is the order right? Try a query that returns no rows and understand why.

**8. Comment every query** (what it answers) and **take one screenshot per query**: `part2_query1_like_orderby.png`, … `part2_subquery.png`.

## Watch out

- Text values use single quotes: `'Overdue'`, not double quotes. Dates are `'2026-10-01'`.
- `LIKE 'M%'` finds names that **start** with M; `LIKE '%@uni.edu'` finds ones that **end** with that text.
- `BETWEEN 2000 AND 3000` **includes** 2000 and 3000.
- `AND` binds tighter than `OR`: use parentheses when you mix them.
- A subquery used with `>` that returns more than one row gives an error – use `IN`, or aggregate to one value.
- Column aliases defined in `SELECT` can be used in `ORDER BY`, but **not** in `WHERE`.

## Practice drills (the TA may ask these live)

1. List the students whose first name starts with `M`, sorted by last name Z→A.
2. List the rooms whose rent is below the average rent.
3. Show the payments with status `Overdue` **or** an amount above 3000.
4. Show the students who have **no** maintenance request (hint: `NOT IN`).
5. What is the difference between `WHERE` and `ORDER BY`?

## Done when

- [ ] 3+ queries with column + table aliases, WHERE (incl. LIKE/IN/BETWEEN), ORDER BY ASC and DESC
- [ ] 1+ subquery, explained in a comment
- [ ] Every query commented, runs without errors
- [ ] Screenshots saved, branch pushed
