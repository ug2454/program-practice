INSERT INTO employees VALUES
    (1, 'Asha Mehta', 'QA Manager', 'Quality', 120000.00, NULL, '2018-03-12'),
    (2, 'Ravi Kumar', 'Senior SDET', 'Quality', 95000.00, 1, '2019-07-01'),
    (3, 'Neha Singh', 'SDET', 'Quality', 76000.00, 2, '2021-01-18'),
    (4, 'Arjun Patel', 'SDET', 'Quality', 76000.00, 2, '2022-06-10'),
    (5, 'Maya Rao', 'Developer', 'Platform', 98000.00, 7, '2020-02-24'),
    (6, 'Kabir Shah', 'Developer', 'Payments', 92000.00, 8, '2021-09-06'),
    (7, 'Priya Iyer', 'Engineering Manager', 'Platform', 135000.00, NULL, '2017-11-20'),
    (8, 'Vikram Das', 'Engineering Manager', 'Payments', 130000.00, NULL, '2018-08-15'),
    (9, 'Sara Khan', 'Junior SDET', 'Quality', 58000.00, 2, '2024-01-08'),
    (10, 'Dev Roy', 'Developer', 'Platform', 88000.00, 7, '2023-04-17');

INSERT INTO projects VALUES
    (101, 'Payment Gateway', 'ACTIVE', '2024-01-10', NULL),
    (102, 'Customer Portal', 'ACTIVE', '2024-03-01', NULL),
    (103, 'Legacy Migration', 'COMPLETED', '2023-02-01', '2024-02-29'),
    (104, 'Analytics Dashboard', 'ON_HOLD', '2024-05-15', NULL),
    (105, 'Mobile Checkout', 'PLANNED', '2025-02-01', NULL);

INSERT INTO project_assignments VALUES
    (2, 101, 50), (2, 102, 50), (3, 101, 100), (4, 102, 100),
    (5, 102, 75), (5, 104, 25), (6, 101, 100), (7, 102, 50),
    (7, 104, 25), (8, 101, 50), (9, 102, 100), (10, 104, 100);

INSERT INTO test_cases VALUES
    (1001, 101, 'Successful card payment', 'API', 'CRITICAL', TRUE, 3),
    (1002, 101, 'Declined card response', 'API', 'HIGH', TRUE, 3),
    (1003, 101, 'Payment page load test', 'PERFORMANCE', 'HIGH', FALSE, 2),
    (1004, 101, 'Invalid CVV validation', 'UI', 'MEDIUM', TRUE, 9),
    (1005, 102, 'User login', 'UI', 'CRITICAL', TRUE, 4),
    (1006, 102, 'Password reset', 'API', 'HIGH', TRUE, 4),
    (1007, 102, 'Profile image upload', 'UI', 'MEDIUM', FALSE, 9),
    (1008, 102, 'SQL injection protection', 'SECURITY', 'CRITICAL', FALSE, 2),
    (1009, 103, 'Migrated account balance', 'API', 'CRITICAL', TRUE, 2),
    (1010, 104, 'Dashboard filters', 'UI', 'MEDIUM', FALSE, 3),
    (1011, 104, 'Large report generation', 'PERFORMANCE', 'HIGH', FALSE, 3),
    (1012, 101, 'Refund processing', 'API', 'HIGH', TRUE, 3);

INSERT INTO test_runs VALUES
    (1, 1001, 3, 'PASS', 12, '2025-01-10 10:00:00', 'QA'),
    (2, 1002, 3, 'FAIL', 8, '2025-01-10 10:05:00', 'QA'),
    (3, 1003, 2, 'BLOCKED', 2, '2025-01-10 11:00:00', 'STAGING'),
    (4, 1004, 9, 'PASS', 25, '2025-01-11 09:30:00', 'QA'),
    (5, 1005, 4, 'PASS', 18, '2025-01-11 10:00:00', 'QA'),
    (6, 1006, 4, 'FAIL', 15, '2025-01-11 10:15:00', 'QA'),
    (7, 1007, 9, 'FAIL', 40, '2025-01-11 10:30:00', 'QA'),
    (8, 1008, 2, 'PASS', 120, '2025-01-12 14:00:00', 'STAGING'),
    (9, 1009, 2, 'PASS', 10, '2025-01-12 15:00:00', 'QA'),
    (10, 1001, 3, 'FAIL', 14, '2025-01-13 09:00:00', 'STAGING'),
    (11, 1002, 3, 'PASS', 9, '2025-01-13 09:10:00', 'STAGING'),
    (12, 1005, 4, 'PASS', 17, '2025-01-13 10:00:00', 'STAGING'),
    (13, 1006, 4, 'PASS', 13, '2025-01-13 10:10:00', 'STAGING'),
    (14, 1010, 3, 'SKIPPED', 1, '2025-01-14 11:00:00', 'DEV'),
    (15, 1011, 3, 'FAIL', 300, '2025-01-14 11:30:00', 'DEV'),
    (16, 1012, 3, 'PASS', 22, '2025-01-15 09:00:00', 'QA'),
    (17, 1001, 2, 'PASS', 11, '2025-01-15 09:15:00', 'QA'),
    (18, 1007, 9, 'PASS', 35, '2025-01-15 10:00:00', 'STAGING'),
    (19, 1001, 3, 'PASS', 10, '2025-01-16 09:00:00', 'QA'),
    (20, 1006, 4, 'FAIL', 16, '2025-01-16 09:30:00', 'QA');

INSERT INTO defects VALUES
    (501, 101, 3, 'Declined payment returns 500', 'CRITICAL', 'FIXED', '2025-01-10', '2025-01-12'),
    (502, 101, 2, 'Load test environment unavailable', 'HIGH', 'OPEN', '2025-01-10', NULL),
    (503, 102, 4, 'Reset token expires immediately', 'HIGH', 'REOPENED', '2025-01-11', NULL),
    (504, 102, 9, 'Large profile image crashes page', 'MEDIUM', 'CLOSED', '2025-01-11', '2025-01-14'),
    (505, 104, 3, 'Report generation timeout', 'HIGH', 'IN_PROGRESS', '2025-01-14', NULL),
    (506, 101, 3, 'Refund audit record missing', 'MEDIUM', 'OPEN', '2025-01-15', NULL),
    (507, 102, 2, 'Login allows weak password', 'LOW', 'CLOSED', '2025-01-09', '2025-01-10'),
    (508, 103, 2, 'Balance differs after migration', 'CRITICAL', 'CLOSED', '2024-02-10', '2024-02-20');
