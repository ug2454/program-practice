-- 1
SELECT * FROM employees;

-- 2
SELECT employee_name, role, salary FROM employees ORDER BY salary DESC;

-- 3
SELECT * FROM employees WHERE team = 'Quality';

-- 4
SELECT * FROM employees WHERE salary BETWEEN 75000 AND 100000;

-- 5
SELECT * FROM employees WHERE employee_name LIKE 'A%';

-- 6
SELECT DISTINCT test_type FROM test_cases;

-- 7
SELECT * FROM test_cases
WHERE automated = TRUE AND priority IN ('HIGH', 'CRITICAL');

-- 8
SELECT * FROM employees ORDER BY hire_date DESC LIMIT 3;

-- 9
SELECT COUNT(*) AS employee_count FROM employees;

-- 10
SELECT team, COUNT(*) AS employee_count FROM employees GROUP BY team;

-- 11
SELECT role, ROUND(AVG(salary), 2) AS average_salary
FROM employees GROUP BY role;

-- 12
SELECT team, AVG(salary) AS average_salary
FROM employees GROUP BY team HAVING AVG(salary) > 90000;

-- 13
SELECT automated, COUNT(*) AS test_case_count
FROM test_cases GROUP BY automated;

-- 14
SELECT result, COUNT(*) AS run_count FROM test_runs GROUP BY result;

-- 15
SELECT project_id, COUNT(*) AS test_case_count
FROM test_cases GROUP BY project_id HAVING COUNT(*) > 2;

-- 16
SELECT tc.test_case_id, tc.title, p.project_name
FROM test_cases tc JOIN projects p ON p.project_id = tc.project_id;

-- 17
SELECT e.employee_name, m.employee_name AS manager_name
FROM employees e LEFT JOIN employees m ON m.employee_id = e.manager_id;

-- 18
SELECT p.project_name, COUNT(tc.test_case_id) AS test_case_count
FROM projects p LEFT JOIN test_cases tc ON tc.project_id = p.project_id
GROUP BY p.project_id, p.project_name;

-- 19
SELECT tc.title, e.employee_name, tr.environment, tr.executed_at
FROM test_runs tr
JOIN test_cases tc ON tc.test_case_id = tr.test_case_id
JOIN employees e ON e.employee_id = tr.executed_by
WHERE tr.result = 'FAIL';

-- 20
SELECT e.employee_name, p.project_name, pa.allocation_percent
FROM project_assignments pa
JOIN employees e ON e.employee_id = pa.employee_id
JOIN projects p ON p.project_id = pa.project_id;

-- 21
SELECT e.* FROM employees e
LEFT JOIN project_assignments pa ON pa.employee_id = e.employee_id
WHERE pa.employee_id IS NULL;

-- 22
SELECT p.project_name, d.severity, COUNT(*) AS defect_count
FROM defects d JOIN projects p ON p.project_id = d.project_id
GROUP BY p.project_id, p.project_name, d.severity;

-- 23
SELECT MAX(salary) AS second_highest_salary
FROM employees WHERE salary < (SELECT MAX(salary) FROM employees);

-- 24
SELECT e.employee_name, e.salary, m.employee_name AS manager_name, m.salary AS manager_salary
FROM employees e JOIN employees m ON m.employee_id = e.manager_id
WHERE e.salary > m.salary;

-- 25
SELECT salary, GROUP_CONCAT(employee_name, ', ') AS employees
FROM employees GROUP BY salary HAVING COUNT(*) > 1;

-- 26
SELECT p.project_name,
       ROUND(100.0 * SUM(tr.result = 'PASS') / COUNT(*), 2) AS pass_percentage
FROM test_runs tr
JOIN test_cases tc ON tc.test_case_id = tr.test_case_id
JOIN projects p ON p.project_id = tc.project_id
WHERE tr.result IN ('PASS', 'FAIL')
GROUP BY p.project_id, p.project_name;

-- 27
SELECT tc.* FROM test_cases tc
LEFT JOIN test_runs tr ON tr.test_case_id = tc.test_case_id
WHERE tr.run_id IS NULL;

-- 28
WITH ranked_runs AS (
    SELECT tr.*, ROW_NUMBER() OVER (
        PARTITION BY test_case_id ORDER BY executed_at DESC, run_id DESC
    ) AS row_num
    FROM test_runs tr
)
SELECT * FROM ranked_runs WHERE row_num = 1;

-- 29
SELECT employee_name, team, salary,
       DENSE_RANK() OVER (PARTITION BY team ORDER BY salary DESC) AS salary_rank
FROM employees;

-- 30
WITH ranked_runs AS (
    SELECT tr.*, ROW_NUMBER() OVER (
        PARTITION BY test_case_id ORDER BY executed_at DESC, run_id DESC
    ) AS row_num
    FROM test_runs tr
)
SELECT tc.test_case_id, tc.title, rr.executed_at
FROM ranked_runs rr
JOIN test_cases tc ON tc.test_case_id = rr.test_case_id
WHERE rr.row_num = 1 AND rr.result = 'FAIL';

-- 31
WITH defect_counts AS (
    SELECT reported_by, COUNT(*) AS defect_count
    FROM defects GROUP BY reported_by
), ranked_reporters AS (
    SELECT *, DENSE_RANK() OVER (ORDER BY defect_count DESC) AS reporter_rank
    FROM defect_counts
)
SELECT e.employee_name, rr.defect_count
FROM ranked_reporters rr
JOIN employees e ON e.employee_id = rr.reported_by
WHERE rr.reporter_rank = 1;

-- 32
WITH ranked_defects AS (
    SELECT d.*, ROW_NUMBER() OVER (
        PARTITION BY project_id
        ORDER BY CASE severity
            WHEN 'CRITICAL' THEN 1 WHEN 'HIGH' THEN 2
            WHEN 'MEDIUM' THEN 3 WHEN 'LOW' THEN 4
        END, created_at
    ) AS severity_rank
    FROM defects d
    WHERE status NOT IN ('CLOSED', 'FIXED')
)
SELECT p.project_name, rd.defect_id, rd.title, rd.severity, rd.status
FROM ranked_defects rd
JOIN projects p ON p.project_id = rd.project_id
WHERE rd.severity_rank = 1;
