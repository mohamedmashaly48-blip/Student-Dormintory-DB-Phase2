# Student Dormitory Database

Team project for **Systems and Database-1**, built on **Microsoft SQL Server**.
The system manages a student dormitory: buildings, rooms, students, staff, room assignments, rent payments and maintenance requests.

## Project status

| Phase | Topic | Status |
|-------|-------|--------|
| 1 | Database files, tables, constraints, keys, ERD | Done |
| 2 | Modifying data, SELECT & subqueries, joins, aggregation, views | In progress |

## Repository structure

```
student-dormitory-db/
├── README.md
├── .gitignore
├── erd/
│   ├── Student_Housing_ERD.drawio      # editable diagram (draw.io)
│   └── Student_Dormitory_ERD.png       # exported image
├── phase1/
│   └── 01_create_database_and_tables.sql
├── tasks/                              # one numbered guide per member (what to do + step-by-step)
│   ├── README.md                       # task board, rules, workflow, schema cheat sheet
│   ├── 01_member1_part1a_insert.md
│   ├── 02_member2_part1b_update_delete_truncate.md
│   ├── 03_member3_part2_select_subqueries.md
│   ├── 04_member4_part3_joins.md
│   ├── 05_member5_part4_aggregation_grouping.md
│   └── 06_member6_part5_views_and_coordination.md
├── phase2/
│   ├── parts/                          # each member edits their own file here
│   ├── Phase2_Queries.sql              # GENERATED: merge of parts/ (one commented script, Part 1-5)
│   └── screenshots/
│       ├── part1_modifying_data/
│       ├── part2_select_subqueries/
│       ├── part3_joins/
│       ├── part4_aggregation_grouping/
│       └── part5_views/
└── docs/                               # reports / non-sensitive documents
```

## Database schema

Seven tables: `Buildings`, `Rooms`, `Student`, `Staff`, `Room_Assignments`, `Payments`, `Maintenance_Requests`.

![ERD](erd/Student_Dormitory_ERD.png)

## How to run

1. Open SQL Server Management Studio.
2. **Before Phase 1:** the script creates database files in `C:\mohamed quiz\Team Project\`. Create that folder (SQL Server must be able to write to it) or edit the 3 `FILENAME` paths in `phase1/01_create_database_and_tables.sql`.
3. Run `phase1/01_create_database_and_tables.sql`. **It drops and recreates `Student_Dormitory`**, so running it again resets all data.
4. Run `phase2/Phase2_Queries.sql`.

## Who does what

See **[tasks/README.md](tasks/README.md)** for the task board and the Git workflow. Each member has a numbered guide in `tasks/` that explains the task and walks through it step by step. Work in your own file in `phase2/parts/`; the coordinator (Member 6) merges them into `phase2/Phase2_Queries.sql`.

## Phase 2 requirements checklist

Taken from the Phase 2 cover sheet.

- [ ] **Part 1 – Modifying Data:** INSERT 5+ rows per table (one multi-row INSERT) ✅ done · 2+ UPDATE · 2+ DELETE (each with WHERE) · 1 TRUNCATE on a table not referenced by a foreign key
- [ ] **Part 2 – SELECT & Subqueries:** 3+ queries with aliases, WHERE (AND/OR, LIKE, IN or BETWEEN), ORDER BY (ASC and DESC) · 1+ subquery
- [ ] **Part 3 – Joins:** INNER, LEFT, RIGHT, FULL OUTER (one each) · 1+ query joining 3 tables
- [ ] **Part 4 – Aggregation & Grouping:** COUNT, SUM, AVG, MAX, MIN · 1+ GROUP BY · 1+ HAVING
- [ ] **Part 5 – Views:** 2+ views (one single-table, one with JOIN or GROUP BY) · SELECT from them · DROP one
- [ ] Screenshots of every query result saved in `phase2/screenshots/<part>/`

## Team



| # | Name |
|---|------|
| 1 | | Mohamed Mohamed Abdelhakeem
| 2 | | Marwan Ahmed
| 3 | | Mazen Mohamed
| 4 | | Amr Alaa
| 5 | | Mohamed Ahmed
| 6 | | Ahmed KHairy

## Conventions

- One SQL script per phase deliverable; every statement is commented and respects the Phase 1 constraints.
- Screenshots: `partN_short-description.png`, e.g. `part3_inner_join.png`.
- Commit messages: `phase2: part3 add FULL OUTER JOIN query`.
- Each member should work on a branch and open a pull request instead of committing straight to `main`.
