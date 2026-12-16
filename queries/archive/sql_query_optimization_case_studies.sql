-- Extracted SQL examples from archive/14_SQL/sql_query_optimization_case_studies.md

-- Section 1
SELECT *
FROM employee
WHERE name = 'Rahul';

-- Section 2
CREATE INDEX idx_employee_name
ON employee(name);

-- Section 3
SELECT *
FROM employee
WHERE UPPER(name) = 'RAHUL';

-- Section 4
SELECT *
FROM employee
WHERE name = 'Rahul';

-- Section 5
SELECT *
FROM employee;

-- Section 6
SELECT id, name
FROM employee;

-- Section 7
SELECT *
FROM employee
ORDER BY salary;

-- Section 8
CREATE INDEX idx_salary
ON employee(salary);

-- Section 9
SELECT *
FROM employee e
JOIN department d
ON e.dept_id = d.id;

-- Section 10
CREATE INDEX idx_dept_id
ON employee(dept_id);

-- Section 11
SELECT *
FROM employee
WHERE dept_id IN
(
SELECT id FROM department
);

-- Section 12
SELECT *
FROM employee e
WHERE EXISTS
(
SELECT 1
FROM department d
WHERE e.dept_id = d.id
);

-- Section 13
SELECT *
FROM employee
WHERE salary BETWEEN 30000 AND 60000;

-- Section 14
CREATE INDEX idx_salary
ON employee(salary);

-- Section 15
SELECT dept, COUNT(*)
FROM employee
GROUP BY dept;

-- Section 16
CREATE INDEX idx_dept
ON employee(dept);

-- Section 17
SELECT *
FROM employee
WHERE dept = 'IT'
AND salary = 50000;

-- Section 18
CREATE INDEX idx_dept_salary
ON employee(dept, salary);

-- Section 19
SELECT *
FROM employee
WHERE salary >
(
SELECT AVG(salary)
FROM employee
);

-- Section 20
SELECT *
FROM employee e
JOIN
(
SELECT AVG(salary) avg_salary
FROM employee
) temp
ON e.salary > temp.avg_salary;

-- Section 21
EXPLAIN SELECT *
FROM employee
WHERE dept='HR';

-- Section 22
CREATE INDEX idx_dept
ON employee(dept);

-- Section 23
SELECT dept, COUNT(*)
FROM employee
GROUP BY dept
ORDER BY salary;

-- Section 24
CREATE INDEX idx_dept_salary
ON employee(dept, salary);

-- Section 25
SELECT *
FROM employee;

-- Section 26
SELECT *
FROM employee
LIMIT 10;

-- Section 27
SELECT name
FROM employee
WHERE name='Rahul';

-- Section 28
CREATE INDEX idx_name
ON employee(name);

-- Section 29
SELECT e.name, d.dept_name
FROM employee e
JOIN department d
ON e.dept_id=d.id;
