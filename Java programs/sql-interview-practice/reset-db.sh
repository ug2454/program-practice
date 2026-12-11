#!/bin/sh
set -eu

cd "$(dirname "$0")"
rm -f practice.db
sqlite3 practice.db < init/01_schema.sql
sqlite3 practice.db < init/02_data.sql
printf 'Created %s/practice.db\n' "$PWD"
sqlite3 -header -column practice.db \
  "SELECT 'employees' AS table_name, COUNT(*) AS rows FROM employees
   UNION ALL SELECT 'projects', COUNT(*) FROM projects
   UNION ALL SELECT 'test_cases', COUNT(*) FROM test_cases
   UNION ALL SELECT 'test_runs', COUNT(*) FROM test_runs
   UNION ALL SELECT 'defects', COUNT(*) FROM defects;"
