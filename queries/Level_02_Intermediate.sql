-- Extracted SQL examples from markdown_notes/Level_02_Intermediate.md

-- Section 1
SELECT * FROM employees
WHERE salary >= 40000.00 
  AND age < 30 
  AND department != 'HR';

-- Section 2
-- Name starting with 'A'
SELECT * FROM employees WHERE name LIKE 'A%';

-- Name containing 'Sh'
SELECT * FROM employees WHERE name LIKE '%Sh%';

-- Section 3
-- Salary range between 40000 and 70000
SELECT * FROM employees WHERE salary BETWEEN 40000.00 AND 70000.00;

-- Filter by specific departments
SELECT * FROM employees WHERE department IN ('Sales', 'IT', 'Finance');

-- Section 4
-- Find employees without a phone number
SELECT * FROM employees WHERE phone_number IS NULL;

-- Replace NULL values with a default value
SELECT name, COALESCE(phone_number, 'No Phone') AS contact_info 
FROM employees;

-- Section 5
SELECT 
    COUNT(emp_id) AS total_employees,
    SUM(salary) AS total_payroll,
    AVG(salary) AS average_salary,
    MAX(salary) AS highest_salary,
    MIN(salary) AS lowest_salary
FROM employees;

-- Section 6
SELECT department, COUNT(emp_id) AS emp_count, AVG(salary) AS avg_sal
FROM employees
GROUP BY department
HAVING AVG(salary) > 50000.00;
