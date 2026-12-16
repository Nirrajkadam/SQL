-- Extracted SQL examples from archive/14_SQL/sql_top50_interview_questions.md

-- Section 1
14_SQL/sql_top50_interview_questions.md

-- Section 2
SELECT dept, COUNT(*)
FROM employee
GROUP BY dept
HAVING COUNT(*) > 5;

-- Section 3
id INT PRIMARY KEY

-- Section 4
dept_id INT,
FOREIGN KEY(dept_id)
REFERENCES department(id)

-- Section 5
name VARCHAR(50) NOT NULL

-- Section 6
salary INT DEFAULT 10000

-- Section 7
CREATE INDEX idx_name
ON employee(name);

-- Section 8
SELECT e.name, d.dept
FROM employee e
INNER JOIN department d
ON e.id = d.id;

-- Section 9
SELECT *
FROM employee e
LEFT JOIN department d
ON e.id = d.id;

-- Section 10
SELECT a.name, b.name
FROM employee a
JOIN employee b
ON a.manager_id = b.id;

-- Section 11
SELECT *
FROM emp
CROSS JOIN dept;

-- Section 12
SELECT COUNT(*) FROM employee;

-- Section 13
SELECT SUM(salary) FROM employee;

-- Section 14
SELECT AVG(salary) FROM employee;

-- Section 15
SELECT MAX(salary) FROM employee;

-- Section 16
SELECT MIN(salary) FROM employee;

-- Section 17
SELECT MAX(salary)
FROM employee
WHERE salary <
(
SELECT MAX(salary)
FROM employee
);

-- Section 18
SELECT name, COUNT(*)
FROM employee
GROUP BY name
HAVING COUNT(*) > 1;

-- Section 19
DELETE e1
FROM employee e1
JOIN employee e2
ON e1.name = e2.name
AND e1.id > e2.id;

-- Section 20
SELECT *
FROM employee
WHERE salary >
(
SELECT AVG(salary)
FROM employee
);

-- Section 21
SELECT dept, MAX(salary)
FROM employee
GROUP BY dept;

-- Section 22
SELECT name,
ROW_NUMBER()
OVER(ORDER BY salary DESC)
FROM employee;

-- Section 23
RANK() OVER(ORDER BY salary DESC)

-- Section 24
DENSE_RANK() OVER(ORDER BY salary DESC)

-- Section 25
ROW_NUMBER()
OVER(PARTITION BY dept ORDER BY salary DESC)

-- Section 26
SUM(salary)
OVER(ORDER BY id)

-- Section 27
SELECT *
FROM employee
WHERE salary >
(
SELECT AVG(salary)
FROM employee
);

-- Section 28
SELECT *
FROM employee e
WHERE salary >
(
SELECT AVG(salary)
FROM employee
WHERE dept = e.dept
);

-- Section 29
START TRANSACTION;
UPDATE employee SET salary=50000;
COMMIT;

-- Section 30
CREATE VIEW emp_view AS
SELECT name FROM employee;

-- Section 31
SELECT *
FROM employee
ORDER BY id DESC
LIMIT 1;

-- Section 32
SELECT *
FROM employee
ORDER BY id ASC
LIMIT 1;

-- Section 33
SELECT *
FROM employee
WHERE MOD(id,2)=0;

-- Section 34
SELECT *
FROM employee
WHERE MOD(id,2)=1;

-- Section 35
UPDATE employee
SET gender =
CASE
WHEN gender='Male' THEN 'Female'
WHEN gender='Female' THEN 'Male'
END;

-- Section 36
SELECT id+1
FROM employee
WHERE id+1 NOT IN
(
SELECT id FROM employee
);
