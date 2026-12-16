-- Extracted SQL examples from markdown_notes/Level_05_Window_Functions.md

-- Section 1
SELECT 
    name, 
    department, 
    salary,
    -- Unique row index
    ROW_NUMBER() OVER (PARTITION BY department ORDER BY salary DESC) AS row_num,
    -- Rank with gaps (1, 2, 2, 4)
    RANK() OVER (PARTITION BY department ORDER BY salary DESC) AS rnk,
    -- Rank without gaps (1, 2, 2, 3)
    DENSE_RANK() OVER (PARTITION BY department ORDER BY salary DESC) AS dense_rnk
FROM employees;

-- Section 2
-- Divide employees into 4 salary quartiles
SELECT name, salary,
       NTILE(4) OVER (ORDER BY salary DESC) AS quartile
FROM employees;

-- Section 3
SELECT name, salary,
       -- Value from previous row
       LAG(salary, 1, 0) OVER (ORDER BY salary DESC) AS prev_higher_salary,
       -- Value from next row
       LEAD(salary, 1, 0) OVER (ORDER BY salary DESC) AS next_lower_salary
FROM employees;

-- Section 4
SELECT name, department, salary,
       FIRST_VALUE(name) OVER (
           PARTITION BY department 
           ORDER BY salary DESC
       ) AS highest_paid_in_dept
FROM employees;

-- Section 5
SELECT name, department, salary,
       -- Cumulative running total within the department
       SUM(salary) OVER (
           PARTITION BY department 
           ORDER BY salary DESC 
           ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
       ) AS running_total
FROM employees;
