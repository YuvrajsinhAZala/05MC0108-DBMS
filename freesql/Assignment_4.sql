/*
Write a PL/SQL block to accept an employee ID and:
 Retrieve employee details
 Calculate yearly salary
 Display whether employee belongs to High Income (>
₹600000/year) or Normal Income.
*/

/*
CREATE TABLE EMPLOYEE (
    EMP_ID NUMBER(5) PRIMARY KEY,
    EMP_NAME VARCHAR2(30),
    SALARY NUMBER(10,2),
    DEPARTMENT VARCHAR2(30)
);
*/

/*
INSERT INTO EMPLOYEE
(EMP_ID, EMP_NAME, SALARY, DEPARTMENT)
VALUES
(101, 'YUVRAJ', 55000, 'IT');

INSERT INTO EMPLOYEE
(EMP_ID, EMP_NAME, SALARY, DEPARTMENT)
VALUES
(102, 'abc', 45000, 'HR');

INSERT INTO EMPLOYEE
(EMP_ID, EMP_NAME, SALARY, DEPARTMENT)
VALUES
(103, 'xyz', 70000, 'IT');

COMMIT;
*/
/*
select * from EMPLOYEE;
*/

SET SERVEROUTPUT ON
SET VERIFY OFF
SET FEEDBACK OFF

DECLARE
    v_emp_id NUMBER(5);
    v_emp_name VARCHAR2(30);
    v_salary NUMBER(10,2);
    v_department VARCHAR2(30);
    v_yearly_salary NUMBER(12,2);
    v_income_status VARCHAR2(20);

BEGIN

    -- Accept Employee ID
    v_emp_id := &v_emp_id;

    -- Retrieve Employee Details
    SELECT emp_name, salary, department
    INTO v_emp_name, v_salary, v_department
    FROM employee
    WHERE emp_id = v_emp_id;

    -- Calculate Yearly Salary
    v_yearly_salary := v_salary * 12;

    -- Check Income Category
    IF v_yearly_salary > 600000 THEN
        v_income_status := 'HIGH INCOME';
    ELSE
        v_income_status := 'NORMAL INCOME';
    END IF;

    -- Display Employee Details
    DBMS_OUTPUT.PUT_LINE(' ');
    DBMS_OUTPUT.PUT_LINE('========== EMPLOYEE DETAILS ==========');
    DBMS_OUTPUT.PUT_LINE('Employee ID     : ' || v_emp_id);
    DBMS_OUTPUT.PUT_LINE('Employee Name   : ' || v_emp_name);
    DBMS_OUTPUT.PUT_LINE('Department      : ' || v_department);
    DBMS_OUTPUT.PUT_LINE('Monthly Salary  : ' || v_salary);
    DBMS_OUTPUT.PUT_LINE('Yearly Salary   : ' || v_yearly_salary);
    DBMS_OUTPUT.PUT_LINE('Income Status   : ' || v_income_status);
    DBMS_OUTPUT.PUT_LINE('======================================');

EXCEPTION

    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Employee ID ' || v_emp_id || ' not found.');

    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);

END;
/

SET SERVEROUTPUT OFF
SET VERIFY ON
SET FEEDBACK ON