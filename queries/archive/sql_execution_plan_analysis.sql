-- Extracted SQL examples from archive/14_SQL/sql_execution_plan_analysis.md

-- Section 1
14_SQL/sql_execution_plan_analysis.md

-- Section 2
EXPLAIN SELECT * FROM employee WHERE id = 10;

-- Section 3
EXPLAIN SELECT *
FROM employee
WHERE name = 'Rahul';

-- Section 4
SELECT * FROM employee
WHERE id IN
(
SELECT id FROM department
);

-- Section 5
table: employee

-- Section 6
EXPLAIN SELECT *
FROM employee;

-- Section 7
CREATE INDEX idx_name
ON employee(name);

-- Section 8
EXPLAIN SELECT *
FROM employee
WHERE salary > 50000;

-- Section 9
CREATE INDEX idx_salary
ON employee(salary);

-- Section 10
EXPLAIN SELECT *
FROM employee
WHERE id = 10;

-- Section 11
EXPLAIN
SELECT *
FROM employee e
JOIN department d
ON e.dept_id = d.id;

-- Section 12
CREATE INDEX idx_dept
ON employee(dept_id);

-- Section 13
EXPLAIN SELECT *
FROM employee
WHERE salary BETWEEN 30000 AND 60000;

-- Section 14
EXPLAIN SELECT *
FROM employee
WHERE id = 5;

-- Section 15
EXPLAIN
SELECT *
FROM
(
SELECT dept, COUNT(*)
FROM employee
GROUP BY dept
) temp;

-- Section 16
EXPLAIN
SELECT *
FROM employee
WHERE salary >
(
SELECT AVG(salary)
FROM employee
);

-- Section 17
EXPLAIN
SELECT *
FROM employee
ORDER BY salary;

-- Section 18
CREATE INDEX idx_salary
ON employee(salary);

-- Section 19
GROUP BY dept
ORDER BY salary;

-- Section 20
CREATE INDEX idx_dept_salary
ON employee(dept, salary);

-- Section 21
SELECT name
FROM employee
WHERE name = 'Rahul';

-- Section 22
CREATE INDEX idx_name
ON employee(name);
