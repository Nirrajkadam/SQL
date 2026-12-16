-- Extracted SQL examples from archive/14_SQL/plsql_master_handbook.md

-- Section 1
14_SQL/plsql_master_handbook.md

-- Section 2
SELECT * FROM employee;

-- Section 3
DECLARE
   -- variable declaration
BEGIN
   -- executable statements
EXCEPTION
   -- error handling
END;
/

-- Section 4
DECLARE
   emp_name VARCHAR2(50);
BEGIN
   SELECT name INTO emp_name
   FROM employee
   WHERE id = 1;

   DBMS_OUTPUT.PUT_LINE(emp_name);
END;
/

-- Section 5
DECLARE
   salary NUMBER := 50000;
BEGIN
   DBMS_OUTPUT.PUT_LINE(salary);
END;
/

-- Section 6
DECLARE
   salary NUMBER := 60000;
BEGIN

   IF salary > 50000 THEN
      DBMS_OUTPUT.PUT_LINE('High Salary');
   END IF;

END;
/

-- Section 7
DECLARE
   salary NUMBER := 30000;
BEGIN

   IF salary > 50000 THEN
      DBMS_OUTPUT.PUT_LINE('High Salary');
   ELSE
      DBMS_OUTPUT.PUT_LINE('Low Salary');
   END IF;

END;
/

-- Section 8
BEGIN

   FOR i IN 1..5 LOOP
      DBMS_OUTPUT.PUT_LINE(i);
   END LOOP;

END;
/

-- Section 9
DECLARE
   i NUMBER := 1;
BEGIN

   WHILE i <= 5 LOOP
      DBMS_OUTPUT.PUT_LINE(i);
      i := i + 1;
   END LOOP;

END;
/

-- Section 10
CREATE OR REPLACE FUNCTION get_salary(empid NUMBER)
RETURN NUMBER
IS
   emp_salary NUMBER;
BEGIN

   SELECT salary INTO emp_salary
   FROM employee
   WHERE id = empid;

   RETURN emp_salary;

END;
/

-- Section 11
SELECT get_salary(1) FROM dual;

-- Section 12
DECLARE
   emp_salary NUMBER;
BEGIN

   SELECT salary INTO emp_salary
   FROM employee
   WHERE id = 10;

EXCEPTION

   WHEN NO_DATA_FOUND THEN
      DBMS_OUTPUT.PUT_LINE('Employee not found');

END;
/

-- Section 13
DECLARE
   emp_salary NUMBER;
BEGIN

   SELECT salary INTO emp_salary
   FROM employee
   WHERE id = 1;

EXCEPTION

   WHEN NO_DATA_FOUND THEN
      DBMS_OUTPUT.PUT_LINE('No record found');

   WHEN TOO_MANY_ROWS THEN
      DBMS_OUTPUT.PUT_LINE('Multiple rows returned');

END;
/

-- Section 14
DECLARE
   salary NUMBER := 20000;
   low_salary EXCEPTION;
BEGIN

   IF salary < 30000 THEN
      RAISE low_salary;
   END IF;

EXCEPTION

   WHEN low_salary THEN
      DBMS_OUTPUT.PUT_LINE('Salary too low');

END;
/

-- Section 15
CREATE PACKAGE emp_package AS

PROCEDURE get_emp;

END emp_package;
/

-- Section 16
CREATE PACKAGE BODY emp_package AS

PROCEDURE get_emp IS
BEGIN
   DBMS_OUTPUT.PUT_LINE('Employee Data');
END;

END emp_package;
/

-- Section 17
EXEC emp_package.get_emp;

-- Section 18
DECLARE

CURSOR emp_cursor IS
SELECT name FROM employee;

emp_name employee.name%TYPE;

BEGIN

OPEN emp_cursor;

LOOP

FETCH emp_cursor INTO emp_name;

EXIT WHEN emp_cursor%NOTFOUND;

DBMS_OUTPUT.PUT_LINE(emp_name);

END LOOP;

CLOSE emp_cursor;

END;
/

-- Section 19
EXIT WHEN emp_cursor%NOTFOUND;
