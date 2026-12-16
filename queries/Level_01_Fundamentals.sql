-- Extracted SQL examples from markdown_notes/Level_01_Fundamentals.md

-- Section 1
-- Create Database
CREATE DATABASE office_db;

-- Create Table
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    salary DECIMAL(10,2),
    join_date DATE
);

-- Section 2
INSERT INTO employees (emp_id, name, age, salary, join_date)
VALUES (101, 'Amit Sharma', 28, 55000.00, '2026-01-15');

-- Section 3
-- Select all columns
SELECT * FROM employees;

-- Select specific columns and eliminate duplicates
SELECT DISTINCT age FROM employees;

-- Section 4
SELECT * FROM employees 
WHERE salary > 50000.00;

-- Section 5
SELECT * FROM employees
ORDER BY salary DESC
LIMIT 3;

-- Section 6
-- Update salary
UPDATE employees
SET salary = 60000.00
WHERE emp_id = 101;

-- Delete record
DELETE FROM employees
WHERE emp_id = 101;

-- Section 7
-- Add a new column
ALTER TABLE employees ADD email VARCHAR(100);

-- Drop table completely
DROP TABLE employees;
