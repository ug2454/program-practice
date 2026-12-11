# SQL Interview Exercises

Use the questions in order. Write and run each query before looking at
`solutions.sql`.

## Level 1: SELECT and filtering

1. Return every column from `employees`.
2. Return employee names, roles, and salaries, ordered by salary from highest to lowest.
3. Find all employees in the `Quality` team.
4. Find employees earning between 75,000 and 100,000, inclusive.
5. Find employees whose name starts with `A`.
6. List the distinct test types in `test_cases`.
7. Find test cases that are both automated and either `HIGH` or `CRITICAL` priority.
8. Return the three most recently hired employees.

## Level 2: aggregation

9. Count the total number of employees.
10. Show the number of employees in each team.
11. Show the average salary for each role, rounded to two decimal places.
12. Find teams whose average salary is greater than 90,000.
13. Count automated and manual test cases separately.
14. Show the number of test runs for each result.
15. Find the project IDs having more than two test cases.

## Level 3: joins

16. List every test case with its project name.
17. List each employee and their manager's name. Include employees without managers.
18. Show every project and its number of test cases, including projects with none.
19. List failed test runs with the test title, executor name, environment, and execution time.
20. Show each employee's project assignments and allocation percentage.
21. Find employees who have no project assignment.
22. Count defects by project name and severity.

## Level 4: interview patterns

23. Find the second-highest distinct salary.
24. Find employees who earn more than their manager.
25. Find duplicate salaries and the employees who share them.
26. Calculate the pass percentage for each project. Exclude `BLOCKED` and `SKIPPED` runs from the denominator.
27. Find test cases that have never been executed.
28. Find the latest run for every test case that has been executed.
29. Rank employees by salary within each team using `DENSE_RANK()`.
30. Find test cases whose latest result is `FAIL`.
31. Find the employee who reported the most defects. Return ties.
32. For each project, return its most severe open defect. Treat `CRITICAL` as most severe, followed by `HIGH`, `MEDIUM`, and `LOW`. Open means any status other than `CLOSED` or `FIXED`.

## Suggested routine

- Solve questions 1-8 without checking answers.
- Send your query and result when stuck; explain what you expected.
- After each level, redo incorrect questions from memory.
- Say the query aloud as: "select these columns, from these rows, where this condition..."
