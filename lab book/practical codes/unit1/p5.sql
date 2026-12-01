SET SERVEROUTPUT ON
SET VERIFY OFF
SET FEEDBACK OFF

DECLARE
    employee emp%ROWTYPE;

    empid NUMBER(3) := &empid;

    bsal NUMBER(10);
    HRA NUMBER(5);
    DA NUMBER(5);
    medical NUMBER(5);
    PF NUMBER(5);
    FIN NUMBER(10,2);

BEGIN

    SELECT * INTO employee
    FROM EMP
    WHERE EID = empid;

    bsal := employee.BASICSAL;

    HRA := bsal * 15 / 100;
    DA := bsal * 50 / 100;
    medical := 500;
    PF := bsal * 10 / 100;

    fin := (bsal + HRA + DA + medical) - PF;

    DBMS_OUTPUT.PUT_LINE('FINAL HRA IS ' || HRA);
    DBMS_OUTPUT.PUT_LINE('FINAL DA IS ' || DA);
    DBMS_OUTPUT.PUT_LINE('FINAL MEDICAL IS ' || medical);
    DBMS_OUTPUT.PUT_LINE('FINAL PF IS ' || PF);
    DBMS_OUTPUT.PUT_LINE('  ');
    DBMS_OUTPUT.PUT_LINE('FINAL SALARY IS ' || fin);

END;
/

SET SERVEROUTPUT OFF
SET VERIFY ON
SET FEEDBACK ON