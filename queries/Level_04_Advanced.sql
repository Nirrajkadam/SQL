-- Extracted SQL examples from markdown_notes/Level_04_Advanced.md

-- Section 1
-- Find employees earning more than the company average
SELECT name, salary 
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);

-- Section 2
-- Find employees earning more than their department's average
SELECT e1.name, e1.salary, e1.dept_id
FROM employees e1
WHERE e1.salary > (
    SELECT AVG(e2.salary) 
    FROM employees e2 
    WHERE e2.dept_id = e1.dept_id
);

-- Section 3
WITH DeptAverage AS (
    SELECT dept_id, AVG(salary) AS avg_sal
    FROM employees
    GROUP BY dept_id
)
SELECT e.name, e.salary, d.avg_sal
FROM employees e
INNER JOIN DeptAverage d ON e.dept_id = d.dept_id
WHERE e.salary > d.avg_sal;

-- Section 4
WITH RECURSIVE OrgChart AS (
    -- Anchor member: Start with CEO
    SELECT emp_id, name, manager_id, 1 AS level
    FROM employees WHERE manager_id IS NULL
    
    UNION ALL
    
    -- Recursive member: Join with children
    SELECT e.emp_id, e.name, e.manager_id, o.level + 1
    FROM employees e
    INNER JOIN OrgChart o ON e.manager_id = o.emp_id
)
SELECT * FROM OrgChart;

-- Section 5
CREATE VIEW high_earners AS
SELECT emp_id, name, salary FROM employees WHERE salary > 80000.00;

-- Query from View
SELECT * FROM high_earners;

-- Section 6
CREATE TEMPORARY TABLE temp_salaries AS
SELECT dept_id, SUM(salary) AS total_sal FROM employees GROUP BY dept_id;

-- Section 7
-- UNION (Removes duplicates)
SELECT name FROM employees_mumbai
UNION
SELECT name FROM employees_pune;

-- UNION ALL (Keeps duplicates - Faster!)
SELECT name FROM employees_mumbai
UNION ALL
SELECT name FROM employees_pune;

-- INTERSECT (Common records only)
SELECT name FROM employees_mumbai
INTERSECT
SELECT name FROM employees_pune;

-- EXCEPT / MINUS (In A but not in B)
SELECT name FROM employees_mumbai
EXCEPT
SELECT name FROM employees_pune;
