-- Extracted SQL examples from markdown_notes/Level_08_Performance_Tuning.md

-- Section 1
-- Create Non-Clustered Index on email column
CREATE INDEX idx_emp_email ON employees(email);

-- Create Composite Index (Multiple columns combined)
CREATE INDEX idx_emp_dept_salary ON employees(dept_id, salary);

-- Section 2
-- Prefix query with EXPLAIN (or EXPLAIN ANALYZE for actual run timings)
EXPLAIN SELECT * FROM employees WHERE email = 'amit@company.com';

-- Section 3
-- Create Partitioned Table by Range
CREATE TABLE sales_data (
    sale_id INT,
    sale_date DATE,
    amount DECIMAL
) PARTITION BY RANGE (sale_date);

-- Define individual partition tables
CREATE TABLE sales_2025 PARTITION OF sales_data
    FOR VALUES FROM ('2025-01-01') TO ('2026-01-01');

CREATE TABLE sales_2026 PARTITION OF sales_data
    FOR VALUES FROM ('2026-01-01') TO ('2027-01-01');
