-- Extracted SQL examples from archive/14_SQL/sql_master_commands.md

-- Section 1
SHOW DATABASES;

-- Section 2
CREATE DATABASE company;

-- Section 3
USE company;

-- Section 4
DROP DATABASE company;

-- Section 5
CREATE TABLE employee(
id INT,
name VARCHAR(50),
salary INT
);

-- Section 6
SHOW TABLES;

-- Section 7
DESC employee;

-- Section 8
INSERT INTO employee VALUES(1,'Rahul',50000);

-- Section 9
INSERT INTO employee(id,name)
VALUES(2,'Amit');

-- Section 10
INSERT INTO employee VALUES
(3,'Neha',45000),
(4,'Pooja',60000);

-- Section 11
SELECT * FROM employee;

-- Section 12
SELECT name FROM employee;

-- Section 13
SELECT * FROM employee
WHERE salary > 50000;

-- Section 14
UPDATE employee
SET salary = 70000
WHERE id = 1;

-- Section 15
DELETE FROM employee
WHERE id = 2;

-- Section 16
DELETE FROM employee;

-- Section 17
SELECT * FROM employee
WHERE salary > 30000 AND id < 5;

-- Section 18
SELECT * FROM employee
WHERE salary > 60000 OR id = 1;

-- Section 19
SELECT * FROM employee
WHERE NOT salary = 50000;

-- Section 20
SELECT * FROM employee
ORDER BY salary ASC;

-- Section 21
SELECT * FROM employee
ORDER BY salary DESC;

-- Section 22
SELECT salary, COUNT(*)
FROM employee
GROUP BY salary;

-- Section 23
SELECT COUNT(*) FROM employee;

-- Section 24
SELECT SUM(salary) FROM employee;

-- Section 25
SELECT AVG(salary) FROM employee;

-- Section 26
SELECT MAX(salary) FROM employee;

-- Section 27
SELECT MIN(salary) FROM employee;

-- Section 28
SELECT * FROM employee
WHERE name LIKE 'R%';

-- Section 29
SELECT * FROM employee
WHERE name LIKE '%a';

-- Section 30
SELECT * FROM employee
WHERE salary BETWEEN 30000 AND 60000;

-- Section 31
SELECT * FROM employee
WHERE id IN (1,3,5);

-- Section 32
SELECT * FROM employee
LIMIT 5;

-- Section 33
SELECT e.name, d.dept
FROM employee e
INNER JOIN department d
ON e.id = d.id;

-- Section 34
SELECT e.name, d.dept
FROM employee e
LEFT JOIN department d
ON e.id = d.id;

-- Section 35
SELECT e.name, d.dept
FROM employee e
RIGHT JOIN department d
ON e.id = d.id;

-- Section 36
SELECT e.name, d.dept
FROM employee e
FULL JOIN department d
ON e.id = d.id;

-- Section 37
ALTER TABLE employee
ADD age INT;

-- Section 38
ALTER TABLE employee
MODIFY age VARCHAR(5);

-- Section 39
ALTER TABLE employee
DROP age;

-- Section 40
DROP TABLE employee;

-- Section 41
CREATE VIEW emp_view AS
SELECT name, salary
FROM employee;

-- Section 42
SELECT * FROM emp_view;

-- Section 43
CREATE INDEX idx_name
ON employee(name);

-- Section 44
DROP INDEX idx_name;

-- Section 45
CREATE TABLE student(
id INT PRIMARY KEY,
name VARCHAR(50)
);

-- Section 46
email VARCHAR(100) UNIQUE

-- Section 47
name VARCHAR(50) NOT NULL

-- Section 48
SELECT * FROM employee
WHERE salary >
(SELECT AVG(salary) FROM employee);

-- Section 49
SELECT salary, COUNT(*)
FROM employee
GROUP BY salary
HAVING COUNT(*) > 1;

-- Section 50
SELECT name,
CASE
WHEN salary > 50000 THEN 'HIGH'
ELSE 'LOW'
END
FROM employee;

-- Section 51
SELECT name FROM emp1
UNION
SELECT name FROM emp2;

-- Section 52
UNION ALL
