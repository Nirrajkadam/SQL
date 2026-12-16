-- Extracted SQL examples from archive/14_SQL/sql_advanced_part3.md

-- Section 1
SELECT DISTINCT salary
FROM employee
ORDER BY salary DESC
LIMIT 1 OFFSET 1;  -- skips highest salary, returns 2nd highest

-- Section 2
SELECT MAX(salary)
FROM employee
WHERE salary <
(
    SELECT MAX(salary)
    FROM employee
);  -- returns 2nd highest salary

-- Section 3
SELECT DISTINCT salary
FROM employee
ORDER BY salary DESC
LIMIT 1 OFFSET 2;  -- skips first two salaries

-- Section 4
SELECT DISTINCT salary
FROM employee e1
WHERE 2 =
(
    SELECT COUNT(DISTINCT salary)
    FROM employee e2
    WHERE e2.salary > e1.salary
);

-- Section 5
SELECT name, COUNT(*)
FROM employee
GROUP BY name
HAVING COUNT(*) > 1;  -- returns duplicate names

-- Section 6
DELETE e1
FROM employee e1
JOIN employee e2
ON e1.name = e2.name
AND e1.id > e2.id;  -- keeps smallest id, deletes duplicates

-- Section 7
SELECT name
FROM employee
GROUP BY name
HAVING COUNT(*) = 1;  -- returns non-duplicate values

-- Section 8
SELECT *
FROM employee
WHERE salary >
(
    SELECT AVG(salary)
    FROM employee
);

-- Section 9
SELECT dept, name, salary
FROM employee e
WHERE salary =
(
    SELECT MAX(salary)
    FROM employee
    WHERE dept = e.dept
);

-- Section 10
SELECT dept, COUNT(*) AS total_employees
FROM employee
GROUP BY dept;

-- Section 11
SELECT dept
FROM employee
GROUP BY dept
HAVING COUNT(*) > 5;

-- Section 12
SELECT *
FROM employee
WHERE join_date =
(
    SELECT MAX(join_date)
    FROM employee
);

-- Section 13
SELECT *
FROM employee
WHERE join_date =
(
    SELECT MIN(join_date)
    FROM employee
);

-- Section 14
SELECT DISTINCT salary
FROM employee
ORDER BY salary DESC
LIMIT 3;

-- Section 15
SELECT dept, SUM(salary) AS total_salary
FROM employee
GROUP BY dept;

-- Section 16
SELECT name, salary,
SUM(salary) OVER (ORDER BY id) AS running_total
FROM employee;

-- Section 17
SELECT name, salary,
salary - LAG(salary)
OVER (ORDER BY salary) AS difference
FROM employee;

-- Section 18
SELECT name, dept, salary
FROM
(
    SELECT name, dept, salary,
    RANK() OVER (PARTITION BY dept ORDER BY salary DESC) rnk
    FROM employee
) t
WHERE rnk = 1;

-- Section 19
SELECT *
FROM employee
WHERE MOD(id,2) = 1;

-- Section 20
SELECT *
FROM employee
WHERE MOD(id,2) = 0;

-- Section 21
UPDATE employee
SET gender =
CASE
    WHEN gender = 'Male' THEN 'Female'
    WHEN gender = 'Female' THEN 'Male'
END;

-- Section 22
SELECT id + 1 AS missing_id
FROM employee
WHERE (id + 1) NOT IN
(
    SELECT id
    FROM employee
);

-- Section 23
SELECT name
FROM emp1
INTERSECT
SELECT name
FROM emp2;

-- Section 24
SELECT name
FROM emp1
WHERE name IN
(
    SELECT name FROM emp2
);

-- Section 25
SELECT name
FROM emp1
WHERE name NOT IN
(
    SELECT name FROM emp2
);

-- Section 26
SELECT *
FROM employee
ORDER BY id DESC
LIMIT 1;
