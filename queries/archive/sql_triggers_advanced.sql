-- Extracted SQL examples from archive/14_SQL/sql_triggers_advanced.md

-- Section 1
14_SQL/sql_triggers_advanced.md

-- Section 2
CREATE TRIGGER before_insert_emp
BEFORE INSERT
ON employee
FOR EACH ROW
BEGIN
   SET NEW.salary = NEW.salary + 1000;
END;

-- Section 3
CREATE TRIGGER after_insert_emp
AFTER INSERT
ON employee
FOR EACH ROW
BEGIN
   INSERT INTO employee_log(emp_id)
   VALUES(NEW.id);
END;

-- Section 4
CREATE TRIGGER after_delete_emp
AFTER DELETE
ON employee
FOR EACH ROW
BEGIN
   INSERT INTO delete_log(emp_id)
   VALUES(OLD.id);
END;

-- Section 5
CREATE TRIGGER before_update_salary
BEFORE UPDATE
ON employee
FOR EACH ROW
BEGIN
   IF NEW.salary < 0 THEN
      SET NEW.salary = 0;
   END IF;
END;

-- Section 6
FOR EACH ROW

-- Section 7
CREATE TRIGGER example_trigger
AFTER INSERT ON employee
BEGIN
   DBMS_OUTPUT.PUT_LINE('Inserted');
END;

-- Section 8
CREATE TRIGGER audit_salary_change
AFTER UPDATE
ON employee
FOR EACH ROW
BEGIN
   INSERT INTO salary_audit(emp_id, old_salary, new_salary)
   VALUES(OLD.id, OLD.salary, NEW.salary);
END;

-- Section 9
CREATE TRIGGER prevent_delete
BEFORE DELETE
ON employee
FOR EACH ROW
BEGIN
   SIGNAL SQLSTATE '45000'
   SET MESSAGE_TEXT = 'Delete not allowed';
END;

-- Section 10
CREATE TRIGGER instead_of_insert_view
INSTEAD OF INSERT
ON emp_view
FOR EACH ROW
BEGIN
   INSERT INTO employee(id,name)
   VALUES(NEW.id, NEW.name);
END;

-- Section 11
CREATE TRIGGER multi_event_trigger
AFTER INSERT OR DELETE OR UPDATE
ON employee
FOR EACH ROW
BEGIN
   INSERT INTO activity_log
   VALUES('Table Modified');
END;

-- Section 12
CREATE TRIGGER salary_validation
BEFORE INSERT
ON employee
FOR EACH ROW
BEGIN
   IF NEW.salary < 10000 THEN
      SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Salary too low';
   END IF;
END;

-- Section 13
CREATE TRIGGER update_timestamp
BEFORE UPDATE
ON employee
FOR EACH ROW
BEGIN
   SET NEW.last_modified = NOW();
END;

-- Section 14
DROP TRIGGER before_insert_emp;

-- Section 15
SHOW TRIGGERS;
