-- Extracted SQL examples from markdown_notes/Level_10_Data_Analytics.md

-- Section 1
SELECT name, salary,
       CASE 
           WHEN salary >= 80000.00 THEN 'Tier 1 - Executive'
           WHEN salary BETWEEN 50000.00 AND 79999.99 THEN 'Tier 2 - Mid-Level'
           ELSE 'Tier 3 - Associate'
       END AS salary_bracket
FROM employees;

-- Section 2
-- Pivot representation using conditional aggregation (standard SQL method)
SELECT 
    department,
    SUM(CASE WHEN country = 'US' THEN salary ELSE 0 END) AS us_payroll,
    SUM(CASE WHEN country = 'IN' THEN salary ELSE 0 END) AS in_payroll,
    SUM(CASE WHEN country = 'UK' THEN salary ELSE 0 END) AS uk_payroll
FROM employees
GROUP BY department;

-- Section 3
-- String Cleaning
SELECT 
    TRIM(LOWER(name)) AS cleaned_name,                  -- Remove spaces and convert to lowercase
    SUBSTRING(phone_number FROM 1 FOR 3) AS area_code    -- Extract first 3 characters
FROM employees;

-- Date Extraction
SELECT 
    join_date,
    EXTRACT(YEAR FROM join_date) AS join_year,           -- Extract year
    EXTRACT(MONTH FROM join_date) AS join_month,         -- Extract month
    AGE(CURRENT_DATE, join_date) AS company_tenure       -- Calculate difference
FROM employees;

-- Section 4
WITH MonthlyRevenue AS (
    SELECT 
        EXTRACT(MONTH FROM sale_date) AS sale_month,
        SUM(amount) AS revenue
    FROM sales
    GROUP BY EXTRACT(MONTH FROM sale_date)
)
SELECT 
    sale_month,
    revenue,
    LAG(revenue, 1) OVER (ORDER BY sale_month) AS prev_month_revenue,
    ((revenue - LAG(revenue, 1) OVER (ORDER BY sale_month)) / 
     LAG(revenue, 1) OVER (ORDER BY sale_month)) * 100 AS mom_growth_percent
FROM MonthlyRevenue;

-- Section 5
-- Find cohort starting month per user
WITH UserCohort AS (
    SELECT user_id, MIN(DATE_TRUNC('month', order_date)) AS cohort_month
    FROM orders
    GROUP BY user_id
)
SELECT 
    u.cohort_month,
    DATE_TRUNC('month', o.order_date) AS order_month,
    COUNT(DISTINCT o.user_id) AS active_users
FROM orders o
JOIN UserCohort u ON o.user_id = u.user_id
GROUP BY u.cohort_month, DATE_TRUNC('month', o.order_date);
