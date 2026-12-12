# Movie Database - SQL Lab

A complete SQL lab built around a movie database, covering everything from basic `SELECT` statements to window functions and correlated subqueries. Built for a DBMS lab course, structured tutorial by tutorial (T1 through T9), mapping to a standard SQL + NoSQL syllabus (Modules 1-3).

Every query in this file is runnable top to bottom in **MySQL**, and the file is written as a **VS Code SQL Notebook** (`.sql` file with `/*markdown*/` blocks that render as notebook markdown cells when opened with the SQL Notebook extension).

---

## What's in this repo

| File | Description |
|---|---|
| `movie_db_tutorials.sql` | The full lab file - T1 to T9, schema creation, sample data, and every query |
| `README.md` | This file |

---

## Tech used

- **MySQL** (8.0+, needed for window functions, `RENAME COLUMN`, and `CHECK` constraint enforcement)
- **VS Code** with the **SQL Notebook** extension (`cmoog.sqlnotebook`) for the notebook-style cell view
- Works just as well pasted directly into **MySQL Workbench** or the **MySQL Shell** if you don't want the notebook view

---

## How to run this

1. Make sure a local MySQL server is running (`net start MySQL80` in PowerShell, or check `services.msc`).
2. Open `movie_db_tutorials.sql` in VS Code.
3. Right-click the tab -> **Reopen Editor With** -> **SQL Notebook**.
4. Connect it to your local MySQL instance (host `127.0.0.1`, port `3306`, your username/password).
5. Run the file **top to bottom** the first time - it creates the database, tables, and inserts all the sample data in order.
6. After that first full run, you can re-run any individual `SELECT` cell on its own any time, since the data is stored permanently on the MySQL server, not inside the notebook.

> Some cells are **intentionally** written to throw an error (they're marked `-- WILL error` right above them). That's not a bug - those are constraint-violation demos (primary key, unique, not null, check, foreign key) included on purpose to show what breaking each rule actually looks like.

---

## Database schema

**`movies`** - the main dataset, 19 films (mix of Tamil/Hindi/Telugu/Malayalam titles and several real Hollywood films)
| Column | Type | Notes |
|---|---|---|
| movie_id | INT | Primary Key |
| movie_title | VARCHAR(100) | |
| genre | VARCHAR(30) | Action, Drama, Comedy, Thriller, Romance, Sci-Fi, Horror |
| language | VARCHAR(20) | |
| director | VARCHAR(50) | |
| lead_actor | VARCHAR(50) | |
| release_date | DATE | |
| duration_minutes | INT | |
| budget_cr | DECIMAL(10,2) | budget, in crores |
| box_office_cr | DECIMAL(10,2) | collection, in crores |
| imdb_rating | DECIMAL(3,1) | |
| status | VARCHAR(15) | Blockbuster / Hit / Average / Flop |

**`movie_catalog`** - a smaller, constraint-heavy table (PK, NOT NULL, UNIQUE, DEFAULT, CHECK, FK to `studios`)

**`studios`** - production houses, the parent table for `movie_catalog`'s foreign key

**`rating_bands`** - reference table (Poor/Average/Good/Excellent) used for the non-equi join demo in T7

**`blockbusters`** - scratch table built via `INSERT INTO ... SELECT`, used for the subquery-driven DML demos in T8/T9

**`movies_scratch`** - a throwaway table used only for the ALTER/RENAME/TRUNCATE/DROP demos in T1, so the main `movies` table never gets touched

---

## Tutorial breakdown

### Module 1 - SQL Fundamentals
| Tutorial | Covers |
|---|---|
| **T1** | Basic `SELECT`, `CREATE TABLE`, column aliasing, arithmetic in SELECT, `WHERE` + comparison operators, `AND`/`OR`/`NOT`, full DML (`UPDATE`/`DELETE` with worst cases), full DDL (`ALTER`, `RENAME`, `TRUNCATE`, `DROP` with worst cases) |
| **T2** | Date functions - `YEAR`/`MONTH`/`DAY`/`MONTHNAME`/`DAYNAME`, `CURDATE`/`NOW`, `DATE_ADD`/`DATE_SUB`, `TIMESTAMPDIFF`, filtering by date |
| **T3** | All 6 constraint types (`PRIMARY KEY`, `NOT NULL`, `UNIQUE`, `DEFAULT`, `CHECK`, `FOREIGN KEY`) with positive and worst-case tests for each, `LIKE`/`IN`/`BETWEEN`/`LIMIT`, `IS NULL`/`COALESCE`/`IFNULL`, FK tested across INSERT/UPDATE/DELETE/TRUNCATE |

### Module 2 - SQL Functions
| Tutorial | Covers |
|---|---|
| **T4** | Operator precedence, number functions (`ROUND`, `TRUNCATE`, `FLOOR`, `CEIL`), string functions (`UPPER`/`LOWER`/`INSTR`/`SUBSTRING`/`TRIM`/`CONCAT`), `CAST`, `COALESCE`, sorting |
| **T5** | More date functions (`DATEDIFF`, `LAST_DAY`, `DATE_FORMAT`, `EXTRACT`, `STR_TO_DATE`, `WEEKDAY`), conditional logic (`CASE WHEN`, `IF`, `IFNULL`, `NULLIF`) |
| **T6** | Aggregate functions (`COUNT`/`AVG`/`MAX`/`MIN`/`SUM`), `GROUP BY` (single and multi-column), grouping with NULLs, `HAVING`, `HAVING` without `GROUP BY`, WHERE vs HAVING |

### Module 3 - Joins, Subqueries, Window Functions
| Tutorial | Covers |
|---|---|
| **T7** | Every join type: `INNER`, `LEFT`, `RIGHT`, simulated `FULL OUTER` (via `UNION`), `CROSS`, `SELF`, `NATURAL`, `USING` clause, equi vs non-equi joins, 3-table joins, joins + `GROUP BY` |
| **T8** | Single-row and multi-row subqueries (`IN`/`NOT IN`/`ANY`/`ALL`), subquery in `FROM` and `SELECT`, subqueries with `INSERT`/`UPDATE`/`DELETE`, window functions (`ROW_NUMBER`, `RANK`, `DENSE_RANK`, `PARTITION BY`, running totals, `LAG`/`LEAD`) |
| **T9** | Correlated subqueries - matching a group's own average/max, correlated subquery in `SELECT`, `EXISTS`/`NOT EXISTS`, correlated `UPDATE`/`DELETE` |

---

## Notes

- Lines marked `-- WILL error` are **deliberate** - they demonstrate what happens when a constraint or syntax rule is broken (duplicate keys, NULL in a NOT NULL column, negative values hitting a CHECK, orphaned foreign keys, window functions used where they're not allowed, etc.). Run them to see the actual error message MySQL gives.
- `TRUNCATE(box_office_cr, 0)` in T4 is the **number function**, not `TRUNCATE TABLE` from T1 - same keyword, completely different job.
- MySQL doesn't have a native `FULL JOIN` - the T7 demo shows the standard workaround (`LEFT JOIN` + `UNION` + `RIGHT JOIN`).
- The GROUP BY "bad practice" query in T6 (selecting a non-aggregated column not in `GROUP BY`) behaves differently depending on your MySQL's `sql_mode` - it may error, or may silently return an arbitrary row's value, depending on whether `ONLY_FULL_GROUP_BY` is enabled.

---

## Author

Built as part of a DBMS lab course assignment (SQL & NoSQL for Data Science).
