SET SERVEROUTPUT ON
SET VERIFY OFF
SET FEEDBACK OFF

ACCEPT choice NUMBER PROMPT 'Enter 1 for Circle Area, 2 for Rectangle Area, 3 for Circle Circumference: '

DECLARE
    r NUMBER;
    l NUMBER;
    w NUMBER;
    choice NUMBER := &choice;

BEGIN

    IF choice = 1 THEN

        r := &r;
        DBMS_OUTPUT.PUT_LINE('Area of Circle = ' || (3.14 * r * r));

    ELSIF choice = 2 THEN

        l := &l;
        w := &w;
        DBMS_OUTPUT.PUT_LINE('Area of Rectangle = ' || (l * w));

    ELSIF choice = 3 THEN

        r := &r;
        DBMS_OUTPUT.PUT_LINE('Circumference of Circle = ' || (2 * 3.14 * r));

    ELSE

        DBMS_OUTPUT.PUT_LINE('Invalid choice');

    END IF;

END;
/

SET SERVEROUTPUT OFF
SET VERIFY ON
SET FEEDBACK ON