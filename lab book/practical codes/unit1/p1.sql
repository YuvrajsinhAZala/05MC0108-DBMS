SET SERVEROUTPUT ON
SET VERIFY OFF
SET FEEDBACK OFF

DECLARE
    r NUMBER;
    l NUMBER;
    w NUMBER;
    ac NUMBER;
    ar NUMBER;
    cc NUMBER;

BEGIN

    r := &r;
    l := &l;
    w := &w;

    ac := 3.14 * r * r;
    ar := l * w;
    cc := 2 * 3.14 * r;

    DBMS_OUTPUT.PUT_LINE(' ');
    DBMS_OUTPUT.PUT_LINE('========== RESULT ==========');
    DBMS_OUTPUT.PUT_LINE('Area of Circle = ' || ac);
    DBMS_OUTPUT.PUT_LINE('Area of Rectangle = ' || ar);
    DBMS_OUTPUT.PUT_LINE('Circumference of Circle = ' || cc);

END;
/

SET SERVEROUTPUT OFF
SET VERIFY ON
SET FEEDBACK ON