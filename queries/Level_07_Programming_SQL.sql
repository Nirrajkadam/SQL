-- Extracted SQL examples from markdown_notes/Level_07_Programming_SQL.md

-- Section 1
-- Procedure creation syntax (PostgreSQL / PL-pgSQL example)
CREATE OR REPLACE PROCEDURE update_emp_salary(
    p_emp_id INT,
    p_increment DECIMAL
)
LANGUAGE plpgsql AS $$
BEGIN
    UPDATE employees
    SET salary = salary + p_increment
    WHERE emp_id = p_emp_id;
    
    COMMIT;
END;
$$;

-- Call the procedure
CALL update_emp_salary(101, 5000.00);

-- Section 2
CREATE OR REPLACE FUNCTION get_annual_salary(p_emp_id INT)
RETURNS DECIMAL
LANGUAGE plpgsql AS $$
DECLARE
    v_salary DECIMAL;
BEGIN
    SELECT salary INTO v_salary FROM employees WHERE emp_id = p_emp_id;
    RETURN v_salary * 12;
END;
$$;

-- Call the function inside a SELECT statement
SELECT name, get_annual_salary(emp_id) AS yearly_package FROM employees;

-- Section 3
-- Trigger Function
CREATE OR REPLACE FUNCTION log_salary_changes()
RETURNS TRIGGER 
LANGUAGE plpgsql AS $$
BEGIN
    IF NEW.salary <> OLD.salary THEN
        INSERT INTO salary_audit_logs (emp_id, old_salary, new_salary, change_date)
        VALUES (OLD.emp_id, OLD.salary, NEW.salary, CURRENT_TIMESTAMP);
    END IF;
    RETURN NEW;
END;
$$;

-- Create Trigger binding to table
CREATE TRIGGER after_salary_update
AFTER UPDATE ON employees
FOR EACH ROW
EXECUTE FUNCTION log_salary_changes();

-- Section 4
CREATE OR REPLACE PROCEDURE process_bonuses()
LANGUAGE plpgsql AS $$
DECLARE
    emp_record RECORD;
    -- Define Cursor
    emp_cursor CURSOR FOR SELECT emp_id, salary FROM employees;
BEGIN
    OPEN emp_cursor;
    LOOP
        FETCH emp_cursor INTO emp_record;
        EXIT WHEN NOT FOUND;
        
        -- Apply custom business logic per row
        UPDATE employees SET bonus = emp_record.salary * 0.1 WHERE emp_id = emp_record.emp_id;
    END LOOP;
    CLOSE emp_cursor;
END;
$$;

-- Section 5
BEGIN
    -- Code execution
    INSERT INTO employees (emp_id, name) VALUES (101, 'Duplicate ID');
EXCEPTION
    -- Catch Primary Key violation error
    WHEN unique_violation THEN
        RAISE NOTICE 'Error: Employee ID already exists!';
END;
