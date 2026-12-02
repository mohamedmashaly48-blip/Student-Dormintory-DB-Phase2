# Task 4 – Part 3: Joins

**Owner:** Member 4 (name: ________)
**File you work in:** `phase2/parts/part3_joins.sql`
**Branch:** `phase2/member4-part3`
**Screenshots go in:** `phase2/screenshots/part3_joins/`

## What you must deliver

- **One query for each join type:** `INNER`, `LEFT`, `RIGHT`, `FULL OUTER` (4 queries).
- **At least one query that joins 3 tables.**

## Background you need to explain

A join combines rows from two tables using a matching condition, normally primary key = foreign key.

| Join | Returns |
|------|---------|
| `INNER JOIN` | only rows that match in **both** tables |
| `LEFT JOIN` | **all** rows of the left table + matches from the right (`NULL` where no match) |
| `RIGHT JOIN` | **all** rows of the right table + matches from the left (`NULL` where no match) |
| `FULL OUTER JOIN` | **all** rows of both tables; `NULL` on the side with no match |

## The relationships you will join on

| Parent | Child | Join condition |
|--------|-------|----------------|
| Buildings | Rooms | `b.Building_Id = r.Building_Id` |
| Rooms | Room_Assignments | `r.Room_Id = a.Room_Id` |
| Student | Room_Assignments | `s.Student_Id = a.Student_Id` |
| Room_Assignments | Payments | `a.Assignment_Id = p.Assignment_Id` |
| Staff | Maintenance_Requests | `st.Staff_Id = m.Staff_Id` |

(Student, Rooms and Staff also link to Maintenance_Requests; Student also links to Payments.)

## Step-by-step

**1. Set up.** Run Phase 1 and `part1a`. Check the ERD in `erd/` so you know which columns link which tables.

**2. Pick a pair of tables for each join and find out which rows have no match.** Do it with data, not by guessing:

```sql
SELECT r.Room_Id FROM dbo.Rooms AS r
WHERE r.Room_Id NOT IN (SELECT Room_Id FROM dbo.Room_Assignments);   -- rooms nobody was ever assigned to
```

In the starting data, **room 10** has no assignment and **staff 1, 2 and 6** have no maintenance requests. Those are the rows your outer joins should reveal. (Part 1b may change the data – re-check after it.)

**3. INNER JOIN** – template:

```sql
SELECT <alias.column AS [Name], …>
FROM   dbo.<TableA> AS a
INNER JOIN dbo.<TableB> AS b ON a.<key> = b.<key>;
```

**4. LEFT JOIN** – put the table whose rows you want **all** of on the left. Example idea: every room with its assignments, so unassigned rooms still appear with `NULL`.

**5. RIGHT JOIN** – put the "keep all" table on the right: `FROM dbo.Room_Assignments AS a RIGHT JOIN dbo.Rooms AS r ON …`.

**6. FULL OUTER JOIN** – same shape with `FULL OUTER JOIN`.

**7. 3-table join** – chain two `ON` conditions:

```sql
SELECT …
FROM   dbo.Student AS s
INNER JOIN dbo.Room_Assignments AS a ON s.Student_Id = a.Student_Id
INNER JOIN dbo.Rooms            AS r ON a.Room_Id   = r.Room_Id;
```

**8. Comment each query**: which join, which tables, and what the `NULL`s mean. **One screenshot per query**: `part3_inner_join.png`, `part3_left_join.png`, `part3_right_join.png`, `part3_full_outer_join.png`, `part3_three_table_join.png`.

## Watch out

- **Ambiguous column name:** `Student_Id`, `Room_Id` and `Status` exist in several tables. Always write `alias.column` (for example `a.Status`) and give the output columns distinct names with `AS`.
- **FULL and RIGHT can look like LEFT.** The foreign-key columns are `NOT NULL`, so every child row has a parent. Unmatched rows therefore exist only on the **parent** side. To make RIGHT JOIN show something useful, put the **parent** table on the right. For FULL OUTER, say honestly in a comment that only one side has unmatched rows – that is correct, not a bug.
- Put filters on the **right** table of a LEFT JOIN in the `ON` clause, not in `WHERE`, or you silently turn it into an inner join.
- Joining on the wrong columns produces a huge cross-product – check the row count.

## Practice drills (the TA may ask these live)

1. List every student with the room number of their active assignment (3 tables).
2. List every building with the number of rooms, including buildings with none (needs LEFT JOIN; the counting is Member 5's topic).
3. Show the rooms that have never been assigned (LEFT JOIN + `WHERE … IS NULL`).
4. Show every maintenance request with the staff member's full name.
5. Explain, with a Venn diagram, the difference between INNER and FULL OUTER.

## Done when

- [ ] One query each for INNER, LEFT, RIGHT, FULL OUTER
- [ ] At least one 3-table join
- [ ] Every query commented, with aliases and no ambiguous columns, no errors
- [ ] Screenshots saved, branch pushed
