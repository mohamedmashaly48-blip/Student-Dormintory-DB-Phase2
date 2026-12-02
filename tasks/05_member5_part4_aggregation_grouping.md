# Task 5 – Part 4: Aggregation and grouping

**Owner:** Member 5 (name: ________)
**File you work in:** `phase2/parts/part4_aggregation_grouping.sql`
**Branch:** `phase2/member5-part4`
**Screenshots go in:** `phase2/screenshots/part4_aggregation_grouping/`

## What you must deliver

- Use **each of the 5 aggregate functions** at least once: `COUNT`, `SUM`, `AVG`, `MAX`, `MIN`.
- At least **1 query with `GROUP BY`**.
- At least **1 query with `HAVING`**.

## Background you need to explain

| Function | Meaning |
|----------|---------|
| `COUNT(*)` | number of rows |
| `COUNT(col)` | number of rows where `col` is not `NULL` |
| `COUNT(DISTINCT col)` | number of different values |
| `SUM(col)` | total |
| `AVG(col)` | average |
| `MAX(col)` / `MIN(col)` | largest / smallest |

- **GROUP BY** makes one result row per group, and the aggregates are calculated per group.
- **WHERE vs HAVING:** `WHERE` filters **rows before** grouping; `HAVING` filters **groups after** aggregation. You cannot use an aggregate in `WHERE`.
- **Rule:** every column in `SELECT` that is not inside an aggregate function must be in `GROUP BY`.

Order of evaluation: `FROM` → `WHERE` → `GROUP BY` → `HAVING` → `SELECT` → `ORDER BY`.

## Step-by-step

**1. Set up.** Run Phase 1 and `part1a`. Look at the numeric columns: `Rooms.Monthly_Rent`, `Rooms.Capacity`, `Payments.Amount`, `Buildings.Number_of_Floors`.

**2. Whole-table aggregates (no GROUP BY)** – one query per function, or several in one:

```sql
SELECT COUNT(*)            AS [Total Students] FROM dbo.Student;
SELECT SUM(p.Amount)       AS [Total Paid]     FROM dbo.Payments AS p WHERE p.Status = 'Paid';
SELECT AVG(r.Monthly_Rent) AS [Average Rent]   FROM dbo.Rooms AS r;
SELECT MAX(p.Amount) AS [Highest], MIN(p.Amount) AS [Lowest] FROM dbo.Payments AS p;
```

**3. GROUP BY** – a per-group version. Template:

```sql
SELECT   <group_column>, <AGGREGATE>(<col>) AS [Alias]
FROM     dbo.<Table>
[WHERE   <row filter>]
GROUP BY <group_column>;
```

Ideas: rooms and average rent per `Room_Type`; payments per `Status`; maintenance requests per `Status`; total paid per student.

**4. HAVING** – keep only the groups that pass a test on the aggregate:

```sql
SELECT   <group_column>, COUNT(*) AS [Cnt]
FROM     dbo.<Table>
GROUP BY <group_column>
HAVING   COUNT(*) >= <n>;
```

Ideas: staff who handled 2 or more requests; students whose total paid exceeds an amount.

**5. Optional: add `ORDER BY`** on the aggregate to make results easy to read (`ORDER BY [Total Paid] DESC`).

**6. Check by hand.** Pick one group, count/add the rows yourself and compare with the result.

**7. Comment each query** and take **one screenshot per query**: `part4_count.png`, `part4_sum.png`, `part4_avg.png`, `part4_max_min.png`, `part4_group_by.png`, `part4_having.png`.

## Watch out

- **Integer average:** `AVG` of an `INT` column (like `Capacity`) returns an integer, truncated. Use `AVG(CAST(Capacity AS DECIMAL(10,2)))` for a true average. `Monthly_Rent` and `Amount` are `DECIMAL`, so they are fine.
- Error "column is invalid in the select list because it is not contained in either an aggregate function or the GROUP BY clause" → add the column to `GROUP BY` or aggregate it.
- Don't write `WHERE COUNT(*) > 2` – that is what `HAVING` is for.
- `SUM` / `AVG` / `MAX` / `MIN` ignore `NULL`s; `COUNT(*)` does not.
- Remember Part 1b changes the data: your numbers may differ from a fresh Phase 1 + 1a. Check your results in the final merged script.

## Practice drills (the TA may ask these live)

1. Number of rooms in each building.
2. Total rent amount paid by each student, only for students above a threshold.
3. The room type with the highest average rent.
4. Staff members who handled more than one maintenance request, most first.
5. Explain WHERE vs HAVING with an example from our tables.

## Done when

- [ ] COUNT, SUM, AVG, MAX and MIN each used
- [ ] 1+ GROUP BY query and 1+ HAVING query
- [ ] Results checked by hand; every query commented, no errors
- [ ] Screenshots saved, branch pushed
