# SQL Interview Practice

This is a lightweight SQLite database stored in one file. SQLite has no server,
container, or background process, so it only uses resources while a command is
running.

The querying skills practiced here transfer directly to MySQL. See
`mysql-notes.md` for the small syntax differences relevant to these exercises.

## Create or reset the database

From the `sql-interview-practice` directory, run:

```bash
./reset-db.sh
```

## Open the SQL prompt

```bash
sqlite3 practice.db
```

Useful prompt commands:

```text
.tables
.schema employees
.headers on
.mode column
.quit
```

Try your first queries:

```sql
SELECT * FROM employees;

SELECT employee_name, role
FROM employees
WHERE team = 'Quality';
```

SQL statements end with a semicolon. Use `Ctrl+C` to cancel an unfinished
statement and `.quit` to exit.

## Files

- `init/01_schema.sql`: tables and relationships
- `init/02_data.sql`: dummy records
- `exercises.md`: questions from beginner to interview level
- `solutions.sql`: reference answers; attempt the question before opening it
- `mysql-notes.md`: SQLite-to-MySQL differences
