-- Extracted SQL examples from markdown_notes/Level_03_Joins.md

-- Section 1
SELECT e.emp_id, e.name, d.dept_name
FROM employees e
INNER JOIN departments d 
ON e.dept_id = d.dept_id;

-- Section 2
SELECT e.name, d.dept_name
FROM employees e
LEFT JOIN departments d 
ON e.dept_id = d.dept_id;

-- Section 3
SELECT e.name, d.dept_name
FROM employees e
RIGHT JOIN departments d 
ON e.dept_id = d.dept_id;

-- Section 4
SELECT e.name, d.dept_name
FROM employees e
FULL OUTER JOIN departments d 
ON e.dept_id = d.dept_id;

-- Section 5
SELECT e.name AS employee_name, m.name AS manager_name
FROM employees e
LEFT JOIN employees m 
ON e.manager_id = m.emp_id;

-- Section 6
SELECT e.name, p.project_name
FROM employees e
CROSS JOIN projects p;
