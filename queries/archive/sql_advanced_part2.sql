-- Extracted SQL examples from archive/14_SQL/sql_advanced_part2.md

-- Section 1
DELIMITER $$

CREATE PROCEDURE GetEmployees()
BEGIN
    SELECT * FROM employee;  -- returns all employee records
END $$

DELIMITER ;

-- Section 2
CALL GetEmployees();  -- execute stored procedure

-- Section 3
DELIMITER $$

CREATE PROCEDURE GetEmployeeById(IN emp_id INT)
BEGIN
    SELECT * FROM employee
    WHERE id = emp_id;  -- filter record using input parameter
END $$

DELIMITER ;

-- Section 4
CALL GetEmployeeById(2);  -- returns employee with id = 2

-- Section 5
DELIMITER $$

CREATE TRIGGER before_insert_employee
BEFORE INSERT ON employee
FOR EACH ROW
BEGIN
    SET NEW.salary = NEW.salary + 1000;  -- automatically increase salary before insert
END $$

DELIMITER ;

-- Section 6
INSERT INTO employee VALUES(5,'Amit',40000);

-- Section 7
41000

-- Section 8
DELIMITER $$

CREATE TRIGGER after_insert_employee
AFTER INSERT ON employee
FOR EACH ROW
BEGIN
    INSERT INTO employee_log(emp_id)
    VALUES(NEW.id);  -- log inserted employee id
END $$

DELIMITER ;

-- Section 9
DELIMITER $$

CREATE TRIGGER after_delete_employee
AFTER DELETE ON employee
FOR EACH ROW
BEGIN
    INSERT INTO delete_log(emp_id)
    VALUES(OLD.id);  -- store deleted employee id
END $$

DELIMITER ;

-- Section 10
START TRANSACTION;

-- Section 11
START TRANSACTION;

UPDATE employee
SET salary = salary - 5000
WHERE id = 1;  -- deduct salary

UPDATE employee
SET salary = salary + 5000
WHERE id = 2;  -- transfer salary to another employee

COMMIT;  -- permanently save changes

-- Section 12
START TRANSACTION;

UPDATE employee
SET salary = salary - 5000
WHERE id = 1;

ROLLBACK;  -- undo changes

-- Section 13
START TRANSACTION;

SAVEPOINT A;  -- create checkpoint

UPDATE employee
SET salary = 60000
WHERE id = 1;

ROLLBACK TO A;  -- rollback to checkpoint only

-- Section 14
SELECT name, salary,
ROW_NUMBER() OVER (ORDER BY salary DESC) AS rank_num
FROM employee;

-- Section 15
SELECT name, salary,
RANK() OVER (ORDER BY salary DESC) AS rank_value
FROM employee;

-- Section 16
SELECT name, salary,
DENSE_RANK() OVER (ORDER BY salary DESC) AS dense_rank_value
FROM employee;

-- Section 17
SELECT name, dept, salary,
ROW_NUMBER() OVER (PARTITION BY dept ORDER BY salary DESC) AS dept_rank
FROM employee;

-- Section 18
SELECT name, salary,
LEAD(salary) OVER (ORDER BY salary) AS next_salary
FROM employee;

-- Section 19
SELECT name, salary,
LAG(salary) OVER (ORDER BY salary) AS previous_salary
FROM employee;

-- Section 20
SELECT name, salary,
NTILE(4) OVER (ORDER BY salary) AS bucket
FROM employee;
