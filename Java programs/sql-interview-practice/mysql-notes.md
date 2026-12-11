# MySQL Notes

The exercises use standard SQL wherever practical. These are the main changes
you would make in a real MySQL database:

| Topic | SQLite used here | MySQL |
|---|---|---|
| Boolean values | `INTEGER` constrained to `0` or `1` | `BOOLEAN` (stored as `TINYINT`) |
| Fixed allowed values | `TEXT` with a `CHECK` constraint | `ENUM(...)` or `VARCHAR` with `CHECK` |
| String aggregation | `GROUP_CONCAT(name, ', ')` | `GROUP_CONCAT(name SEPARATOR ', ')` |
| Current date/time | `datetime('now')` | `NOW()` |
| Date difference | `julianday(end) - julianday(start)` | `DATEDIFF(end, start)` |

`SELECT`, filtering, sorting, joins, grouping, subqueries, CTEs, and window
functions used in the exercises work almost identically in MySQL 8.
