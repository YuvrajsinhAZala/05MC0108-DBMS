SET SERVEROUTPUT on
SET verify off
SET feedback off

DECLARE
    v_eid      NUMBER;
    v_basicsal NUMBER;
    v_deptno   NUMBER;
BEGIN

    v_eid := &eid;

    -- Calling procedure
    pac1.pro1(v_eid, v_basicsal);
    DBMS_OUTPUT.PUT_LINE('-----------procedure output--------');
    DBMS_OUTPUT.PUT_LINE('Employee ID = ' || v_eid);
    DBMS_OUTPUT.PUT_LINE('Basic Salary = ' || v_basicsal);

    -- Calling function
    v_deptno := pac1.fun1(v_eid);
    DBMS_OUTPUT.PUT_LINE('-----------function output--------');
    DBMS_OUTPUT.PUT_LINE('Department No = ' || v_deptno);

END;
/

SET SERVEROUTPUT off
SET verify on
SET feedback on