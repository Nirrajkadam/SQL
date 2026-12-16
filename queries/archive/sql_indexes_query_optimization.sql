-- Extracted SQL examples from archive/14_SQL/sql_indexes_query_optimization.md

-- Section 1
CREATE INDEX idx_employee_name
ON employee(name);  -- speeds up search on name column

-- Section 2
CREATE UNIQUE INDEX idx_email
ON employee(email);

-- Section 3
CREATE INDEX idx_name_salary
ON employee(name, salary);

-- Section 4
SELECT *
FROM employee
WHERE name='Rahul'
AND salary=50000;

-- Section 5
DROP INDEX idx_employee_name
ON employee;

-- Section 6
SHOW INDEXES FROM employee;

-- Section 7
id INT PRIMARY KEY

-- Section 8
CREATE INDEX idx_gender
ON employee(gender);

-- Section 9
EXPLAIN
SELECT *
FROM employee
WHERE name='Rahul';

-- Section 10
SELECT *
FROM employee;

-- Section 11
SELECT *
FROM employee
WHERE id=10;

-- Section 12
SELECT *
FROM employee e
JOIN department d
ON e.dept_id=d.id;

-- Section 13
CREATE INDEX idx_dept
ON employee(dept_id);

-- Section 14
SELECT *
FROM employee
WHERE salary+1000 > 50000;

-- Section 15
SELECT *
FROM employee
WHERE salary > 49000;

-- Section 16
SELECT *
FROM employee;

-- Section 17
SELECT name, salary
FROM employee;

-- Section 18
SELECT *
FROM employee
LIMIT 10;

-- Section 19
SELECT name
FROM employee e
WHERE EXISTS
(
SELECT 1
FROM department d
WHERE e.dept_id=d.id
);

-- Section 20
WHERE dept_id IN (...)

-- Section 21
SELECT *
FROM employee
ORDER BY salary;

-- Section 22
CREATE INDEX idx_salary
ON employee(salary);

-- Section 23
CREATE INDEX idx_department
ON employee(dept);

-- Section 24
GROUP BY dept

-- Section 25
SELECT COUNT(*)
FROM employee;

-- Section 26
SELECT COUNT(name)
FROM employee;

-- Section 27
SELECT *
FROM employee
WHERE UPPER(name)='RAHUL';

-- Section 28
SELECT *
FROM employee
WHERE name='Rahul';

-- Section 29
salary >= 30000
AND salary <= 60000

-- Section 30
salary BETWEEN 30000 AND 60000;

-- Section 31
SELECT *
FROM employee
WHERE id=5;

-- Section 32
CREATE MATERIALIZED VIEW emp_summary
AS
SELECT dept, COUNT(*)
FROM employee
GROUP BY dept;
