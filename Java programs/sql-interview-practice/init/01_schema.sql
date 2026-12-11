PRAGMA foreign_keys = ON;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    role VARCHAR(50) NOT NULL,
    team VARCHAR(50) NOT NULL,
    salary DECIMAL(10, 2) NOT NULL,
    manager_id INT NULL,
    hire_date DATE NOT NULL,
    FOREIGN KEY (manager_id) REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    status TEXT NOT NULL CHECK (status IN ('PLANNED', 'ACTIVE', 'COMPLETED', 'ON_HOLD')),
    start_date DATE NOT NULL,
    end_date DATE NULL
);

CREATE TABLE project_assignments (
    employee_id INT NOT NULL,
    project_id INT NOT NULL,
    allocation_percent INT NOT NULL,
    PRIMARY KEY (employee_id, project_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id),
    FOREIGN KEY (project_id) REFERENCES projects(project_id)
);

CREATE TABLE test_cases (
    test_case_id INT PRIMARY KEY,
    project_id INT NOT NULL,
    title VARCHAR(150) NOT NULL,
    test_type TEXT NOT NULL CHECK (test_type IN ('API', 'UI', 'PERFORMANCE', 'SECURITY')),
    priority TEXT NOT NULL CHECK (priority IN ('LOW', 'MEDIUM', 'HIGH', 'CRITICAL')),
    automated INTEGER NOT NULL CHECK (automated IN (0, 1)),
    created_by INT NOT NULL,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (created_by) REFERENCES employees(employee_id)
);

CREATE TABLE test_runs (
    run_id INT PRIMARY KEY,
    test_case_id INT NOT NULL,
    executed_by INT NOT NULL,
    result TEXT NOT NULL CHECK (result IN ('PASS', 'FAIL', 'BLOCKED', 'SKIPPED')),
    duration_seconds INT NOT NULL,
    executed_at DATETIME NOT NULL,
    environment TEXT NOT NULL CHECK (environment IN ('DEV', 'QA', 'STAGING', 'PROD')),
    FOREIGN KEY (test_case_id) REFERENCES test_cases(test_case_id),
    FOREIGN KEY (executed_by) REFERENCES employees(employee_id)
);

CREATE TABLE defects (
    defect_id INT PRIMARY KEY,
    project_id INT NOT NULL,
    reported_by INT NOT NULL,
    title VARCHAR(150) NOT NULL,
    severity TEXT NOT NULL CHECK (severity IN ('LOW', 'MEDIUM', 'HIGH', 'CRITICAL')),
    status TEXT NOT NULL CHECK (status IN ('OPEN', 'IN_PROGRESS', 'FIXED', 'CLOSED', 'REOPENED')),
    created_at DATE NOT NULL,
    resolved_at DATE NULL,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (reported_by) REFERENCES employees(employee_id)
);
