-- Extracted SQL examples from archive/14_SQL/sql_cursor_master.md

-- Section 1
14_SQL/sql_cursor_master.md

-- Section 2
SELECT * FROM employee;

-- Section 3
DELIMITER $$

CREATE PROCEDURE count_employees()

BEGIN

DECLARE empid INT;
DECLARE finished INT DEFAULT FALSE;
DECLARE total INT DEFAULT 0;

DECLARE emp_cursor CURSOR FOR
SELECT id FROM employee;

DECLARE CONTINUE HANDLER FOR NOT FOUND SET finished = TRUE;

OPEN emp_cursor;

read_loop: LOOP

FETCH emp_cursor INTO empid;

IF finished THEN
LEAVE read_loop;
END IF;

SET total = total + 1;  -- increment counter

END LOOP;

CLOSE emp_cursor;

SELECT total;  -- display total employee count

END $$

DELIMITER ;

-- Section 4
DELIMITER $$

CREATE PROCEDURE low_salary_employees()

BEGIN

DECLARE empid INT;
DECLARE empsalary INT;
DECLARE done INT DEFAULT FALSE;

DECLARE emp_cursor CURSOR FOR
SELECT id, salary FROM employee;

DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

OPEN emp_cursor;

read_loop: LOOP

FETCH emp_cursor INTO empid, empsalary;

IF done THEN
LEAVE read_loop;
END IF;

IF empsalary < 50000 THEN

SELECT empid, empsalary;  -- print low salary employees

END IF;

END LOOP;

CLOSE emp_cursor;

END $$

DELIMITER ;

-- Section 5
DELIMITER $$

CREATE PROCEDURE increment_it_salary()

BEGIN

DECLARE empid INT;
DECLARE finished INT DEFAULT FALSE;

DECLARE dept_cursor CURSOR FOR
SELECT id FROM employee
WHERE dept = 'IT';

DECLARE CONTINUE HANDLER FOR NOT FOUND SET finished = TRUE;

OPEN dept_cursor;

read_loop: LOOP

FETCH dept_cursor INTO empid;

IF finished THEN
LEAVE read_loop;
END IF;

UPDATE employee
SET salary = salary + 3000
WHERE id = empid;

END LOOP;

CLOSE dept_cursor;

END $$

DELIMITER ;

-- Section 6
DELIMITER $$

CREATE PROCEDURE backup_employee()

BEGIN

DECLARE empid INT;
DECLARE empname VARCHAR(50);
DECLARE done INT DEFAULT FALSE;

DECLARE emp_cursor CURSOR FOR
SELECT id, name FROM employee;

DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

OPEN emp_cursor;

read_loop: LOOP

FETCH emp_cursor INTO empid, empname;

IF done THEN
LEAVE read_loop;
END IF;

INSERT INTO employee_backup
VALUES(empid, empname);

END LOOP;

CLOSE emp_cursor;

END $$

DELIMITER ;

-- Section 7
DELIMITER $$

CREATE PROCEDURE delete_low_salary()

BEGIN

DECLARE empid INT;
DECLARE done INT DEFAULT FALSE;

DECLARE emp_cursor CURSOR FOR
SELECT id FROM employee
WHERE salary < 20000;

DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

OPEN emp_cursor;

read_loop: LOOP

FETCH emp_cursor INTO empid;

IF done THEN
LEAVE read_loop;
END IF;

DELETE FROM employee
WHERE id = empid;

END LOOP;

CLOSE emp_cursor;

END $$

DELIMITER ;

-- Section 8
DECLARE emp_salary INT;  -- variable to store salary
DECLARE done INT DEFAULT FALSE;  -- loop exit flag

DECLARE emp_cursor CURSOR FOR
SELECT salary FROM employee;  -- cursor query

DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

OPEN emp_cursor;  -- start cursor

read_loop: LOOP

FETCH emp_cursor INTO emp_salary;  -- fetch salary row-by-row

IF done THEN
LEAVE read_loop;  -- exit loop when rows finished
END IF;

SELECT emp_salary;  -- process each salary

END LOOP;

CLOSE emp_cursor;  -- release memory

-- Section 9
DELIMITER $$

CREATE PROCEDURE cursor_example()

BEGIN

DECLARE emp_id INT;
DECLARE finished INT DEFAULT 0;

DECLARE emp_cursor CURSOR FOR
SELECT id FROM employee;

DECLARE CONTINUE HANDLER FOR NOT FOUND SET finished = 1;

OPEN emp_cursor;

read_loop: LOOP

FETCH emp_cursor INTO emp_id;

IF finished = 1 THEN
LEAVE read_loop;
END IF;

SELECT emp_id;  -- display id row-by-row

END LOOP;

CLOSE emp_cursor;

END $$

DELIMITER ;

-- Section 10
CALL cursor_example();

-- Section 11
DELIMITER $$

CREATE PROCEDURE increase_salary()

BEGIN

DECLARE empid INT;
DECLARE done INT DEFAULT FALSE;

DECLARE salary_cursor CURSOR FOR
SELECT id FROM employee;

DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

OPEN salary_cursor;

read_loop: LOOP

FETCH salary_cursor INTO empid;

IF done THEN
LEAVE read_loop;
END IF;

UPDATE employee
SET salary = salary + 1000
WHERE id = empid;  -- increment salary row-by-row

END LOOP;

CLOSE salary_cursor;

END $$

DELIMITER ;

-- Section 12
DELIMITER $$

CREATE PROCEDURE update_hr_salary()

BEGIN

DECLARE empid INT;
DECLARE finished INT DEFAULT FALSE;

DECLARE dept_cursor CURSOR FOR
SELECT id FROM employee
WHERE dept = 'HR';

DECLARE CONTINUE HANDLER FOR NOT FOUND SET finished = TRUE;

OPEN dept_cursor;

read_loop: LOOP

FETCH dept_cursor INTO empid;

IF finished THEN
LEAVE read_loop;
END IF;

UPDATE employee
SET salary = salary + 2000
WHERE id = empid;

END LOOP;

CLOSE dept_cursor;

END $$

DELIMITER ;

-- Section 13
UPDATE employee
SET salary = 50000
WHERE id = 1;

-- Section 14
DECLARE emp_cursor CURSOR FOR
SELECT * FROM employee;

-- Section 15
DECLARE CONTINUE HANDLER FOR NOT FOUND
SET done = TRUE;

-- Section 16
DECLARE empname VARCHAR(50);
DECLARE empsalary INT;

DECLARE emp_cursor CURSOR FOR
SELECT name, salary FROM employee;

-- Section 17
FETCH emp_cursor INTO empname, empsalary;

-- Section 18
IF empsalary < 50000 THEN

UPDATE employee
SET salary = salary + 5000
WHERE id = empid;

END IF;
